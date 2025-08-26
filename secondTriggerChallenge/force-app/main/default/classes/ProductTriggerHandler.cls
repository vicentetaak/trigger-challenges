public class ProductTriggerHandler {
    public static void handleAfterInsert(List<Product2> products) {
        List<PricebookEntry> priceBookEntries = new List<PricebookEntry>();

        Pricebook2 pricebook = [SELECT Id FROM Pricebook2 WHERE IsStandard = true LIMIT 1];

        List<CurrencyType> currencieTypes = [SELECT IsoCode FROM CurrencyType WHERE IsActive = true];

        for(Product2 product : products) {
            for(CurrencyType currencyT : currencieTypes) {
                priceBookEntries.add(new PricebookEntry(
                    Pricebook2Id = pricebook.Id,
                    Product2Id = product.Id,
                    UnitPrice = 0,
                    CurrencyIsoCode = currencyT.IsoCode,
                    IsActive = true
                ));
            }
        }
        insert priceBookEntries;
    }
}
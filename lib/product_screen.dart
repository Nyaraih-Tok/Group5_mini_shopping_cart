import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/products_model.dart';
import 'cart_provider.dart';

class ProductScreen extends StatelessWidget {
  final List<Product> products = [
    Product(
      id: '1',
      name: 'iPhone 14',
      description: 'Latest Apple smartphone with advanced features',
      price: 999.99,
      imageUrl:
          'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBxAQEBMODhINEhANDRANDQ0NDw8ODg8PFR0XFhURFRUYHjQgGBomHRUVIjQtMTUrLy4uFyAzODMwNygtLisBCgoKDQ0OGBAQGDcdHR0rLSs3KzUtLTc1LTcsKys4Ky0wLSstKystKzE3Ny0tKy0tNy0tLS0rKy0rKystKy0rLf/AABEIANQAoAMBIgACEQEDEQH/xAAcAAABBQEBAQAAAAAAAAAAAAAFAAEDBAYHAgj/xABREAABAwICBAYKDQkHBQAAAAABAAIDBBEFIQYSMUEHE1FhgZEiMjRScXShsbPSFBUkNkJTVHN1kpOywRYXIyUzNWJy8UNkgpSio9EmY4PT4f/EABoBAAIDAQEAAAAAAAAAAAAAAAABAwQFAgb/xAAoEQACAgICAQMEAgMAAAAAAAAAAQIRAwQhMRITMkEFM1GBcZEiI0L/2gAMAwEAAhEDEQA/AOg8Iem8eFRAACWqnDvY8BOqxrR200p+DGL+EnIby3iNfpVitYTJNWTsY7NrYpH0sWru1Y4zdw5ypdO681mMVbpM46aV9OGEktEdOeLay3IZNdx8JWNr658jyATYE5DaedddHPYea6cnuqRxNwTryuceXa+5S4qf4+T/AHfWWYa97eyBdlvJJGRstJhlYZWXPbDsTz86dhR7Mc/x8nTx3rKvNUTs7aSXPJrmyyFptuBvt5tq3eh2ijK2N000krGB0jY2xBusTGOzLict+xAMfwviZpKZ51rNY4OtqlzHDWY4j4Lgi+RUZ72dN8ZN9rJ/ymdiDw0vklmDAbNa2V4dI4ZlrTfsRnmd3hVeQkA8rbgjlI/otJweYCyuxiOCUNfBQQmeWNwBEgjt2LgRZwMjxcbxcJSaSsEPgOiuN1zRNTRcRA8XZNPJxYeDmHAyEveCDtAsUaPBTjx21tL/AJupHmjXdSVHI+yzpbcr4QnKjhjuCzHQDaspiQCQ1tXUXce9F2Wv5FzRuLVZBInqLNF3WlfkOtfWM1XY3FsjcX2ZLiWkHBTIZ3voJqZsEji4Q1D3xviuSeLvYh4HLe9toUuHZ8vccrKvng52Maqd89T0TPCXt1UfHVP28n/K1buCqtH9rQdE7vVUZ4MKz42h+3Pqqwpp/Jy9rAu5Iy5xqp3T1HTM8/ireE1FbUzx00U8/GTyNjZrTPa3WJtcm+xHRwYVnxtD9ufVWm0I0ENHUtq6qWJ74c4IYCXM1zca73EAdje9hvtmLWPceWQ5d/XjBtTTZU/NzjXy2D/NVHqJzwf44OybWxaw2FtZO12XPqrqsdSFKJFYjCLMmP1TO38HH3Y3pJgrmyzyTyQawH6eT2bSvz7UuuSw812ldr0B0yhxam46MaksRDamnLtYxON7EHe02NjzEbQVXlp45WOima18UrDHLG7tXsO0G3n2g5hcj4NC7C9I30Gs4xySVFESbXc0AvieRsudRv1io8uPxZsamz6y57QDxUH2diHKaupNxncmaQrKOcYpL8+s02uCL3B/Bayu7vruetqfTSIbV0V9wIJvYi4vy8oXLLQDmqiW6vY7SchbMgC/ULedHMBiLWm+07RyEnZ1KCDDQDcNA5xcnoJ2KzV1Yp2hosXnMDbZHIGowPSWroQ9tM6IsldruhnjEsYkAtxjc7tNugofV1Uk0j553mSWZxdJIQBc2sABsa0DK25ZX25n23y5M7daLYZiAmBByeBcgZXSApVfbP8AnCOsrecCQtjNbsyo5xcZ/wBtDvWCqu2d84fOFuuBM2xeu5qOb00Si2PtsX5O6yPshtXUqSonyQOtqFirkgkxVVUhU9WoaqpQmoqVPCJTzS4LstWqr6tDZKlV3Tq7jRj7FhllYrMVYs8yZWI5VbjRnS8kainqkQglusvRym60eHsupoySJsDcnQZh2dC5HMb6YttbKvhBztsY0FdjpmWGdrDMk7LDb5FxGnk19LI5PjMSjkH8rgCPJZczk5K/wep+n4HGLn+gbiB931vPW1XkmkSc6wJ22GQ2XKr47Jq19U7kxCrBHMZZLqaOQOFwRnuKjLx7ab58ouRttzLNY9fjrnZnbo2rTWQzE6PXzsTfPLIgjeCmwKLZafaWvA9iFoIAOtU9843ybtsRusLbVFgV+OFtgsD0nLyKP2sN9r7fNn/myvwMEQ7Hab2zub7Lk7z5B4UNtglR5ndcuPK8kda3HA462K13ik3poViY2AuY03sXtaQDYkE52O5bLgfP60rvFJfTRKHZ+2wfTOu1MqCV8yI1T1n6+RZMI2VJvgHVk6EzSqxVPQ6RyuQiVZKxOeoy5MU4arEeCllhZ6Y5W4CoIororRUqk8kijPC26L2GQXK12GwWQvDaVaCIsjY6SRzWRxRuklkd2rGNzc7LmXHm5OkX9PUplTSir4qn4lp/SVhMTbZERgXlf1G3heFyOny0riHJXQDL+Vq1seJPrah9W8Oa1w4unidbWigHatP8R7Y85tuWTi99kXj8H3WrSy4vSwRXy2eseFYtdL8sz+kXdtX9IVfpZFQBI2Ejlsr+kDgayqIIIdXVTmuBu1zTI8gg7wQb3VBVUU32euMdy+QJF7uXyBeUkAMb8vkCQH9SnSQAxcRZw2tcCDtsQVs+CPLE67xWX00KxoAJaDsL2AjlBIuFseCc/rOu8Vm9PEoNj7bFLpnTaxyz1e5Gq1+Sz1c9Z8IlSTBdQ5U3BWZlGGK1FFeTIQxTRRKaKC6JUtHddOSRA4tkFLTXWgw+jXuhoEepKPwZAkkkBrWjMknYBzqO3J0iTHr+TFQ0xJAAzOwLC6YaRCsf7EpnXo4ZAZZGnsaydpyt30TTs3E57AF50x0u48OoaFx9jG7KmqbcOquWKM7Ww8p2v2dr2wfDabZzbAFu/T9Lx/2T7/B6DS0/H/JmjweOw6Fkme+2Lx+D7rVuMOjsOhYguDdLGFxADa6nu4mwF2sAzPOQFJ9QfC/kubnsRlq/9q7whQKxX/tXeEKus0yhJJJJgJJJJACb2zfnGfeC13BWf1lXeLTeniWQINxq31i9urbbrXFrc91rODB1sSrvFpfTxKDP7GKXtZ0WtegFW5F6x6ESsuVTginLkoll1PDTXVynpLozRYcpvgjWNtg6koLo5R4eilDhfMvGN4xTUAs+8s+rdlLGRrHLIvd/Zt2ZnPkBRDDPI6SLWLVlJ0lZI5kcMbp53sihibrSSyZNaOTlJ3AbScgudaXaVvrfc9OHxUYPZMOUtU4bHS8jORnSdwFXHsWqK2QPqHAhh/QwRgtgh/lbvd/Ec/AMlQhhW1q6McfMuWbOHTjiVy5Y1HSrQ4fTKvRU6O0kK1Vwi7FUXKVlh0LmmMe+V3jtF96BdVhZl0LlmN++V3jtF96BZe87SKm77f2Z6v8A2r/CLEcllXRHSIe7asAAAV1UAGgNaGiWSwA3CwtZDlQMsSSSZMB0kyYu3bzsABLj4BtKAPTO2Z84z7wWn4NjbEa3xeb00SBYZHE4vfM9rWwMa4RudqvklJ7EavbOta9t+SNcHB/WFZ8xL18dEocquNHM/azf1BuvEFNcq3FTlxR3DcMvuUcMbohhjcmVcOw2+5aSlw5rG6z7NaBck5ABWY4mRC5zJFw0bTz8wQrFKwu2nZsaO1b/APVaxa7mzRwavkynj+Pua0x0142kEGYgcY4fwA9r4Tnzb1zysbmTndzi5xJLnOcdrnE5uPOtBiUhJKz9UtvHgjijSNqGKOKNRB7mqxTRqMBXqVqkiuSN8sIUcSNU0ao0bEZpmJTlSHfBKxmS5LjnvmdsyraLM5DtoF2EMy6FymdoOl7AQCDXU4IIBB7Bm7wrM23cUUdt3EzekXdtX4/V+lkQ9ENI+7av6Qq/SyIeqaM4SZJJMQifJtWxwCmEMLHADjZmNllkHb9lmGA7Q0C2W87VjT59q12EVGvTxHe1nFO5ns7E+SxSYItVrgezIYXhpaJCxpkAO0B1rofwYsviNYP7vL6aJWqp+Sfgfj1sUreaklP+9CuasbjfB1nC6C60kbBGMrXt0DnUVDEGNvyrzVVLIxeVzG3742LvAN6ljFItY8aRDVPOe3lz2lA625Vyoxum74nnAt51VfX07/hHPlCvYZqJo4pKKM9XNQCrC2lVTMeOwc082w9Sy+KUhb0LShOM1wXI1JcAgFXqRyFvfYqzSzrlqmQSi4s1FCUcpgs7h0l1oqQqHIyJsuBuS5NU+/Fnj9P6Ni643Z0LklV78WeP0/o2LM2Xwilsu4mY0i7tq/pCr9LIh6IaR921f0hV+lkQ9VyiMmTpkxCVzDa8wuORcx9uMYDY6w2Padmtu5wqaSQBapx2/axdibC7pP0meWQAstNwJsvi1cP7nN5JoVgZPxHnC3PBFXsp8SxKpl/Z0+HVUz+UtZLG6w58rJdM7g+TqWmeljKICJhaZ3NBsc2wtOx7h8JxtkOk7r8qxDSp73Fxc4ucc3Oddx6Vl8bxuWolfNKTxk0jpH55Bx+COYCw8DULM5UvmkWfV8ejVOx53KetPHjb+U9ayglXoTlP1WHrM3NLpE9vwj1o3T6RNkGrMA4HeDZw8BXMGVJVmGvIXcczT4JI7Dize4hQ6wMkJ4xoGsQ0WlYOUt+EOcdSCsqNU+Yqph+MOaQQSLG4INiEVqWMqRrx6rZzmW5NZMfM1/PsO9Xse2mql/ZcjtKaqQZwirvZbDD5LhcswesIfquuC1xaQ4WcHA2II3FdDwee4C7m7RxJmmYcuhckqz/1i36QgHUxl11qjGsQ3viAeYHaerNcO0exEVWk8dS03bPizpIz/wBsuOp/psszYfRS2GD9I+7av6Qq/SyIcUR0j7tq/pCr9LIhyhKbEmTpkwEkkkgDzJ+I84RHD6gMGKN+FOI4By6hqI3vHUyyHP8AxHnCePump/mkv9cLljiVpdqiU8ozUZCQ7PCV16smslY7G1l6D14ISTsdlmKchF6DECCs+Cpon2XSk0NSaNrOOOAnj/bxga7W7ZmAeV4HWMttlrdGKnXDdXPWAsG5k35Aud4TWkEZ7CCDzo1iNTMyPXgkkjikOrOyI8WQ87CXDPVd5/CrWHN/yyRbHiueTUafaWMp4JKKncHVUzHRTOjILaSFws/Wds41wu0DaASTY2XOODj99UVt1YwdCq1IAFhYAbAFa4Of33ReOMUedFf1XklZ60j7uq/pCr9LIh6IaSd3Vf0hWelkQ5QoBJJJJiEkkkkB4k/EecL3CPdVT4ZPvheJPxHnU9G29VVeGT74SY0QSsURar00aruYkBBqrzZTFq8lqAIiF5IUxavJCQ7IrL01PZIBMLLdLJYrU4TO14McmbJGlkg3lp3jn3+FZGJGcNlsU1x0IqYnA6N7on9tG4tJGxw2h45iCCp+Dj99UXjjFf0pi1o4qgbvc8p6C6In/UFQ4N/31ReOMUuWXlFM4jGmx9JO7qv6QrPSyIeiGknd1X4/V+lkQ5RnY6ZJMgQ6SZOgDxJ+I84VzDh7rqv/ACffCpyfiPOFewgXrKrwSekak+wXRNMxVXxorLEqz4kxg4sXksV50aidGlQFMtXgtVwxqN0aQFUtTAKwWLzqIAaMIlSKlGxEKZiADgh46nlh3vic6PmkZ2bT5Lf4kB4NjfGqI8tXGVpsGNntPI5pI5r5oBoNT8XpBTxbo8SMfQ1xH4LpvigXZDpJ3dWfSFV6WRDkR0mHu6r3+76vMfOyIagTFdJJJAx0kydAHmT8R50SwEXrKr+WT0jUNk/EecIto2y9bVAWNmSWI2H9IzNIQWfEoXQItxC8upkwAr4FE6BGnUyidTIACuhXh0SMOplE6mQAIMKbiUVNMm9jIGD2Qq7TxKZlMrcMCALdAxDcEZq6URDlxMO+tn+KN0jLIThY/wCqYd3u+E9Oq3JKQkB9LoizEa1h+DiFVlzGR7geogoUuqcN+iT45zisLXGGcMFXqi4hmaAwSO71jmhovsDhmeyXKr/0O1C6BrkSdMkmMdOmSQB5lOR5hfqzRvRO3thO3L9LBI5oO/NsuX+EEoMV6gmkY+OogJE9KWkC1y9jdjrfCyycOTmukwR0xlOvfsZDsJ0zw+ZoMrzSybHRyskkiB/gkYCbcxAI5TtRUY9h3y2k65fUTtCpkJpVG6kVv29w75bR9cvqJjjmHfLaPrl9RFoZRdRqM0SIHGsO+W0fXL6iY4zh3y2j65fURaAGmiTewUS9ucO+W0fXL6ib24w75bR9cvqI4AoCiUjKayt+3OHfLaTrl9RJ2NYcB3bSdHHE9Woi0BFFGevIDlKBaMt4/SmPUzDa9xuOSFrrnwdgVJjmmtNE0ihc6acghkxjMcMJ+MAd2T3DaLgAHM3tZazgF0MkjJxeqaWmaMx0TX9s5jrF85G0AgWbyjWOwtJ5kwSO0PYHAtcAQQQWkXBByII3rmmmfBhhhY6ohjkp3F+bKZ4bDmc7RuBa3oACSSSGzCnQCl+Mq/rQ/wDrXg6C0vxlT9aL1EySYhvyIpu/qfrReom/Imm7+p+tF6iSSAF+RNN39T9aL1F4doNTbRJVAjMEOiBBG8HUySSTYIrz6IwPfqvfM7+K0DXnnLgy5Uo0Ao7dtU7B8NmX+lJJJDG/IGj76p+uz1UhoBRn4VT9dnqpJIESfm8o++qvrx+om/N5R9/VfXj9RJJAD/m8o++qvrx+on/N3R9/VfaR+okkgD2ODii7+r+0j9Rehwa0XxlX9pF6iSSAOiaG8FuFQsZUOhdPJ2wNU7jGA8vFgBp6QV0ZJJcnR//Z',
    ),
    Product(
      id: '2',
      name: 'Samsung Galaxy',
      description: 'Android flagship with amazing camera',
      price: 899.99,
      imageUrl:
          'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBw0QDg4NDQ0NDQ0NDQ4ODQ0NDw8NDQ0NFREWFhURFRUYHSggGBolGxUVITEhJSkrLi4uFyszODMtQyktMCsBCgoKDg0OGA8QFy4dHR0tLy0tLS0rKystKysrNysrLS0rKysrLS0vLSstLS0tKy0tLS0tKysrLS0rLS0tKy0rK//AABEIAR0AsQMBIgACEQEDEQH/xAAcAAEAAQUBAQAAAAAAAAAAAAAAAgEDBAUHBgj/xABSEAACAQICAggPDAcHBQAAAAAAAQIDEQQFEiEGEzFBUXSTtAcyM1JTVWFxcnOBkbHR0hciIzQ1QnWSlKGz0xQVFiRUssElRGJjgoPwQ2SkwuH/xAAZAQEAAwEBAAAAAAAAAAAAAAAAAQIDBAX/xAAlEQEAAgICAgICAgMAAAAAAAAAAQIDETEyBCESUXGBEzMUQfD/2gAMAwEAAhEDEQA/AO4gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAEalSMU5SajFbrbsgJA1GK2R4Sm9GVRJ76lOnSa8lSUX9xZ/azBdlhy+F/MJ1I3oNF+1mC7LDl8L+YP2swXZYcvhfzBqRvQaL9rMF2SHL4X8wftZguyQ5bC/mDUjeg0P7W4LskOWwv5hX9rMF2SHLYX8wakb0Hn6+zDAU4qpVqxpU5dLVq1cPTpyV7XjJztLyXLHugZL2xwf2rDe2QPTg8x7oGS9scH9qw3tlH0Qcl7Y4PyYnDP8A9wPUA8v7oOS9scH9pw3tj3Qcl7Y4P7ThvbA9QDy/ug5L2xwf2nDe2V90DJe2OD+04b2wPTg8x7oGS9scH9qw3tkqez3JpNRWYYNtuy/ecNu/XA9KC1h8RTqRU6c4zi1dSi7prhLoAAADmnRQ2Q1acoYWjN05SUnKcXaUKS969F/NlKWkr7qUHa2kzpZw/omS/tCXcoPd4zXNMUbsrbh5WptdOG2VZwpQbdnJNyqSVrqEUm5NXV3uK+tos4XHYarJU6VZbY9UYVYOjKo95Rd3FvuXTe9c0eyXFN4mrHXo0W6NOO9GENSt33eT4XNvfNPiI213Uk3ZNXV/I9Zactt+kRWHvLdyz301Zp8AsWMBXlUo0Kk76c6EHNvXKck3HTb329FNvfbuZB0VncbUksVKAlCpKMowhXrygqscNR2yNKS0oVq85xpUac1vx05qTW+oNb5AlJ/u+J4xlXOZ/wDwi/CYZFDLYaTrYm2Kxc7OtiK6VSUp2taN9UYrcSW8jNjQp9jp/Uh6ihJSPQilaxqIcXymZ3KSo0+x0+Th6iSo0+xUuTh6iiZNEahaCNCnv06fJw9Rq8mniKlTERxODpUYQklSe1KN9b96m+nVrPSXCbdFyKKTX3EtIW1h6fY6fJw9RNYen2KlycPUXIomoidLxC2sNS7FS5OHqE8FRknGVCjKL3VKlTaf3F9RJpFZ0vDG2PYmWV4/Cyw8pRwGNrrDYjC3k6VKvU6lWpp9LeS0ZLct5LdujJNJrcaTXeOG50veYd8GY5e13/0iB2/D9JDwY+g87yKxW/prWfS4ADBYOIdEr5RfiHznEHbziHRK+UX4l85rmuHsrfh4HPspdZ7dScY1rJVITejGropJTjJ6oyskmnZO173bRqMHkVWclt8lTppq+hOFarJdbCMW0n3ZNLum/wA4zTaHtNKMXXsnVqTiqkaWklKMIRepys1dyTs9SSs29TQ2S14yW36OIptrSTjTp1FHf0JxSs+/dcKFvh8iN6ehpxSSSSikoxjBNtQhFKMY3e7ZJa99698zpZXiFh1i3Sf6O3oqpePDa9r3tfVcw7xajKEtKE4xnCW45Qkrptbz3mt5pmW80xDw6wjqv9HUtJU7R3b3te17X12udHvUfH/oZ/liAoULoSJt/u2J4xlPOKhauTl8VxXGMp5xUK24IbLTJRkY6kXIyPTcbJiy5FmPGRdjIrK0MiJdijHjUXCi/TmuFGctqr0UTSKQLqRSZaxCiRJRJJE1ErtbTV52veYf6Ry/nMDt2H6SHgx9BxTPl8Hh/pHL+cwO14fpIeDH0HD5PZaq4ADnWDhGz3XjP9iS/wDKxB3c4Rs7+OrxMudYg1w9lb8ObbJoSjiqrd9GtJ1qcuuhN31d53j34moqzTsor319bStd7ySPeYqhCdJ7eqe0Rl01ZuMYza+Y09LSslqhreq6MLKsLhNO+DlRlWjrjbbv0hb72uNW13q3YpyW9YWx6nWyLel/BUXTpUqUumpUowmutqXcpR8jlo9+LL5FWS1bgOmsajTOZVBS5S5ZCtyb+K4vjGVc4qFtsm/iuL8flXOKhW3BDLTJxkWbldI9RyL7qpK7Zusvyackp4hypp61SWqo1/ifze9u94tbF8Apv9KqK6hJxoJ7jmumqd224u7d7yPSNnPkvqdQ3x0/3KxRwtKHSU4R7tryf+p6y60uBeYNlDFstzw8HvaL4Y6vuLMqTju7m8zLRVq+pjaWLGJJInoWK6IS1GyJfBUPpDL+cwOx5X1Cl4uPoOPbJF8FR+kMv5zA7DlXxej4uPoOPyOy0MoAHOkODbPH++X/AMmfOsQd5OG9Er5Rl4l85rmuHsrfhzfZLi3LETp3e14duhSjvRUXacl3ZSTk3v37iNLVco2knbXeMovfT3U++eiz7K5VZbfRadSSW20m1FykkltkG9Tukrx3b3avfVqsPkeInJKt8BBbs6rTklwQgneT7i1cLW6UtWd6lMTD0+GxLq0qVaXT1aUZ1Ha2lUu4yl5XFy/1EyMEkkopxhGMYU4uzcacVaKb33vvutg7K71G2U8qi5QpcshW5c/uuL8flXOKhZbLq+K4vx+Vc4qFbcEMkt15NRdtbtqXCy7Ytz1OLe4pRb7yes9Ryw9/hKCpUqdJf9OnGHfaWt+V3flJtlaktb77LbZxOnaVwQuVQTEriJIgiaIW2SRSxIoyE7afZN1Gj9IZfzmB17Kvi9HxcfQcj2S9Ro/SGX85gdiw3U4eBH0HH5HZeF0AGCQ4R0Qqulj3K1r0pat3+81zu5wPZ2/33/alzqua4eyt+HnmRUUtxJd5WKsi2dTJW5QpcpckVFylylwFy9T+LYvjGU84qFi5fofF8VxnKecVCtuCGyVMjVoXTXCrGwjSLiono/JzabjLsRtlGnNu8tFRn4cdT9flMi5qcvk6ba+ZLd/wy67/AJ/Q2phaNS1iVSqIlSE7XEySZaTJKRGlolduLltMlcjSdtVsnfwNH6Qy/nMDsGX1NKjSla16cXbyHHtk7+ApfSGX85gdeyn4vR8VH0HF5HZpThlgA51w4R0SElmMkkktqepal8ZrndzhHRL+Up+LfOa5rh7K34eWZS4bI3OtkrcpcpcALlBcoAbMnC9RxHGso5xUMUysF1KvxrKOc1Ct+Ew9ZCmXo0ycYF2MTtmXOtqmXqba1b3AVUSSRVKakipCxUhKtytylijQFxMkmWkySkRpO2u2TP4Cj9IZfzmB2TBxSp00kklCNktSWo4vskl8DR4/gOcQO04XqdPwI+g4fJ7N8XC6ADmaBwbol/KU/FvnNc7ycF6JfylPxb5zXNcPZW/DyxQModbIuUBQBcowUYC5mZf1OtxvKOczMK5m5b0lXjmT85mVvwmOXvVAmol3QJaJ07ZaWtEWLuiRaG06QsSSK2KpBGlEitiSRKxAxqsba970MtaZmyimmnuNWZqaknGTi92Lt3+6Xr7Vt6YuyGfwVHj+A5xE7fhep0/Aj6Dg+eTvTo8ewPOIneMJ1On4EfQjg8vv+m+HqugA5WwcE6Jb/tKfi3ziud7OBdEz5TqeLlziua4eyt+HlmUBS51si5QFAK3KFAAM7K+lqccyfnMzAM7KtypxzJ+czKX4TXl0xoWJNFDc0i0RaJsiyUaQJIoVRKukkiViiJIgUsabOve1IPr4ffF+po3ZotksrSoLuVX98C9Oyt+GmzefvKPHsF+PE+gMJ1On4uHoR88ZnL3tDjuC/HifQ2E6lT8XD0I4vM7/AKa4Oq8ADkbBwHomfKdTwJc4rnfjgHRM+U6ngS5xXNsPZW/DyzKAodTIKAoABQADOyncqcdyfnMzAM/KdyfHcn5zMpfqmvLqDRQnJEDZbSjIsmyLRIgCtgSrMKokiCJIKpHl9kVfSxKinqpU4xfhtuT+5xPQY3Fxo05VZ61Hcjvzm+liu+/6vePFqUpSlObvKcnKT4ZN3Zrij3tnkn1pazF6qHHcH+PE+i8H1Kn4uHoR845g9VHjmD/GifR2D6lT8XD+VHD5v9kfhrg6rwAONuHz/wBEz5TqeBLnFY+gD5+6JnynU8CXOKxrh7K34eVAKHWyCgINPWBIEbP0lLMCRn5R8/juUc5ma5Jmxyj53Hco5zMpfqmvLqcy3InMtSZrDQU95+ck0Y82W1VlHcergetFtIlltFLGN+nJbsH/AKWn6SE8zgvmVH9Vf1J1KrMsW8TiKdKOnUkox3t9yfBFb7NViM4qWtTpxh/ik9N+bUvSabEOc5adSUpy3Ly3lwLgXcReuOZ5Z2tEK5ljp4iak1o0432unwcMpcMn92537CJNEToiNemEzti5huUeOYT8aJ9H4PqVPxcP5UfN+Y7lHjmE/GifSGC6lT8XD+VHl+b/AGR+HTg6rwAONuHz70TPlOp4EucVj6CPnzom/KdXwZc4rGuHsrfh5UFAdbIKAoBUoAAM/KfncdyjnMzXmdlL6bjuU84mUv1TXl1SbLMmTmyzJm0NEJFuRORbkWQtTMaojImY9QvCssSqYszKqmNNGsMLLDIlxopol2csLMl72jxzCfjRPo/BdSp+Lh/Kj5yzOPvKT/7zCfjRPo3BdSpeLh/Kjy/N/s/TqwdV4AHG2D596KFNrM6l1a8ZW5eq/RJec+gjnvRN2HTxaWIw6vVhraScm5Ws7pJtxaUdxNpxWp3dtMdtW9q2jcOJlDPrZLjItxeHqys7XppVY+eNy3+qsX/C4jkp+o6/lH2y1LDBl/qrF/wuI5KfqH6qxf8AC4jkp+obj7NMMGZ+qsX/AAuI5KfqH6qxf8LiOSn6huPs0wzMy+rGEKs5tRjTxOWVZt/NpwxL0peTSXnH6qxf8LiOSn6i5h8uxCc41MHip0atOVGvGFKWm6UrO8L6tKMlGSvqvG2+VvO49Jjl0+puvvsszR4rBZ1mmDhGjWwk8yoU0o08Th1UjiFTS96qsGm00rL3yT1brMl7NJ9qcy+o/ZLVzUXmJenky1JnmpbMZ9qcy5N+yQey6p2pzHk37Jf+Wn2j29HNliZoHsrqdqsx5N+yW5bKKnarMeTfslozY/tExLdVEWJRNS9klXtXmHJv2SD2RVe1eYcnL2S8eRj+2U0t9NtoBQNO9kFXtXmHJy9ki8+xD1U8qx8pPcW1zs35Ik/5OP7U/it9MzOHqw8fnVMdhIwXDLbU7eZH0Tg18FTX+XD+VHF9gOwnMMXjKOY5pSWGw+Gblh8Lvub+dL/l7retZ9uPO8jJGS+4dOOvxrqQAGDQAAEJUYN3cIt8LSbKbRT6yH1UXABb2in1kPqobRT6yH1UXABb2in1kPqobRT6yH1UXABb2in1kPqobRT6yH1UXABbVGHWR+qiWhHrV5kSAEdCPWrzIaEetXmRIAR0I9avMhoR61eZEgBHa49avMhtcetXmRIAR0I9avMhtcetXmRIAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAH/2Q==',
    ),
    Product(
      id: '3',
      name: 'Google Pixel',
      description: 'Pure Android experience with best-in-class camera',
      price: 799.99,
      imageUrl:
          'https://via.placeholder.com/150/00FF00/000000?Text=GooglePixel',
    ),
    Product(
      id: '4',
      name: 'MacBook Pro',
      description: 'Powerful laptop for professionals',
      price: 2399.99,
      imageUrl: 'https://via.placeholder.com/150/FFFF00/000000?Text=MacBook',
    ),
  ];

  ProductScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.pushNamed(context, '/cart');
                },
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Consumer<CartProvider>(
                  builder: (context, cart, child) {
                    return CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.red,
                      child: Text(
                        cart.itemCount.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Image.network(
                product.imageUrl,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 50,
                    height: 50,
                    color: Colors.grey[300],
                    child: const Icon(Icons.shopping_bag),
                  );
                },
              ),
              title: Text(
                product.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.description),
                  const SizedBox(height: 4),
                  Text(
                    '\$${product.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              trailing: Consumer<CartProvider>(
                builder: (context, cart, child) {
                  final isInCart = cart.items.any(
                    (item) => item.product.id == product.id,
                  );
                  return ElevatedButton(
                    onPressed: () {
                      if (!isInCart) {
                        cart.addItem(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${product.name} added to cart!'),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      } else {
                        Navigator.pushNamed(context, '/cart');
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isInCart ? Colors.orange : Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(isInCart ? 'View Cart' : 'Add to Cart'),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

namespace training.travel;

using {
  cuid,
  managed
} from '@sap/cds/common';
using {
  Amount,
  Rate
} from './types';

entity Trips : cuid, managed {
  tripNumber         : Integer;
  status             : String;
  employee           : String;
  purpose            : String(200);
  startDate          : Date;
  endDate            : Date;
  isAbroad           : Boolean default false;
  settlementCurrency : String(3) default 'PLN';
}

entity Expenses : cuid {
  expenseDate  : Date;
  expenseType  : String(20);
  description  : String(120);
  amount       : Amount;
  currency     : String(3);
  exchangeRate : Rate;
  amountLocal  : Amount;
}
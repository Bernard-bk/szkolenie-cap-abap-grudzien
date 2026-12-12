using {cuid, managed} from '@sap/cds/common';
using {Amount, Rate} from './types';

namespace training.travel;

entity Trips : cuid, managed {
    tripNumber         : Integer;
    status             : String;
    employee           : Association to Employees;
    purpose            : String(200);
    startDate          : Date;
    endDate            : Date;
    isAbroad           : Boolean default false;
    settlementCurrency : String(3) default 'PLN';
}

entity Employees : cuid, managed {
    employeeNumber : String(10);
    name           : String(80);
    email          : String(120);
    trips          : Association to many Trips
    on trips.employee = $self;
}

entity Expenses : cuid, managed {
    expenseDate  : Date;
    expenseType  : String(20);
    description  : String(120);
    amount       : Amount;
    currency     : String(3);
    exchangeRate : Rate;
    amountLocal  : Amount;
}

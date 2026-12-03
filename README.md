# Клиенттерді сервистік компанияларға онлайн жазу үшін мобильді қосымша

Автор: Жұмабай Дамир, ВТ(КИ)к-24-1б

## Мәселе
Сервистік компанияларға (салон, автосервис, клиника) жазылу көбіне телефон арқылы жүреді: клиент бос уақытты біле алмайды, әкімші жазбаларды қолмен жүргізеді, қателер мен қайталанған жазбалар шығады. Мобильді қосымша клиентке бос уақытты көріп, онлайн жазылуға, ал компанияға жазбаларды бір жерде басқаруға мүмкіндік береді.

## Акторлар
- Клиент
- Компания әкімшісі

## Талаптар
### Функционалдық
### Функционалдық емес

## Диаграммалар
### 1. Use Case
![Use Case](diagrams/01-usecase.png)
### 2. Class
![Class](diagrams/02-class.png)
### 3. Activity: Онлайн жазылу
![Activity](diagrams/03-activity.png)
### 4. Sequence: Онлайн жазылу
![Sequence](diagrams/04-sequence.png)
### 5. ER диаграммасы
![ER](diagrams/05-er.png)

Деректер қоры: db/schema.sql, db/queries.sql

### 6. Архитектура (C4)
![Context](diagrams/05-c4-context.png)
![Container](diagrams/05-c4-container.png)
### 7. Интерфейс
Figma: https://www.figma.com/proto/x4xoueTmyYsQAMWwUQ0vr1/Untitled?node-id=2-2&p=f&t=3yQVZlgEKByd7Hh0-0&scaling=min-zoom&content-scaling=fixed&page-id=0%3A1&starting-point-node-id=2%3A2

![Экран 1](diagrams/ui/01-login.png)
![Экран 2](diagrams/ui/02-companies.png)
![Экран 3](diagrams/ui/03-services.png)
![Экран 4](diagrams/ui/04-datetime.png)
![Экран 5](diagrams/ui/05-slot-busy.png)
![Экран 6](diagrams/ui/06-confirm.png)
![Экран 7](diagrams/ui/07-success.png)
![Экран 8](diagrams/ui/08-history.png)
![Экран 9](diagrams/ui/09-booking-details.png)


### 8. Сапа
Тест-кейстер: [tests.md](docs/tests.md)
Жобалау үлгісі, қауіпсіздік: [quality.md](docs/quality.md)

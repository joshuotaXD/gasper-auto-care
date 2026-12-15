update public.seasonal_promotions
set
  title = 'Christmas Promo',
  current_price = null,
  previous_price = null,
  vehicle = null,
  features = array[
    'Detail 2 cars the same day at regular price and get $50 OFF the 3rd car (friend or family).',
    'Same day, same visit.',
    'Motorcycles excluded.',
    'Cannot be combined with the $180 sedan promotion.'
  ],
  is_active = true
where title = 'Christmas Promo';

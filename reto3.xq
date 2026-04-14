<ul>
{
  for $libro in //libro
  let $novedad := $libro/publicacion
  where $novedad > 2022
  return 
  <li>
  {$libro/titulo/text()} (¡Novedad!)-{/$libro/precio/text()}€
  </li>
  
}
{
  for $libro in //libro
  let $antiguo := $libro/publicacion
  where $antiguo <=2022
  return
  <li>
  {$libro/titulo/text()} - {$libro/precio/text()}€
  </li>
}
</ul>

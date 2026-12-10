let map = new ol.Map({
    target: 'map',
    view: new ol.View({
        center: ol.proj.fromLonLat([2.337720, 48.860294]),
        zoom: 18,
    }),
});

let fond = new ol.layer.Tile({
  source: new ol.source.OSM
})
map.addLayer(fond)
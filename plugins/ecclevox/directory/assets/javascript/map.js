let map;

async function initMap() {
    const { Map, InfoWindow } = await google.maps.importLibrary("maps");
    const { AdvancedMarkerElement } = await google.maps.importLibrary("marker");

    map = new Map(document.getElementById("map"), {
        zoom: 6,
        center: new google.maps.LatLng(51.973, -124.189),
        mapTypeId: "roadmap",
        mapId: "ca96fd2ce50582e2",
    });

    let items = JSON.parse(document.getElementById('churchdirectoryjson').innerText);
    let bounds = new google.maps.LatLngBounds();
    const infoWindow = new InfoWindow();

    console.log(items);
    let markercount = 0;
    for (const item of items) {

        // const pin = new PinElement({
        //     glyph: item.name,
        // });

        if( item.lat > 40 && item.long < -100 ) {

            let position = new google.maps.LatLng(item.lat, item.long);
            const marker = new AdvancedMarkerElement({
                position: position,
                map: map,
                title: item.name,
                // content: pin.element,
            });
            bounds.extend(position);
            markercount++;


            // Add a click listener for each marker, and set up the info window.
            marker.addListener("click", ({ domEvent, latLng }) => {
                const { target } = domEvent;

                let l = '<h6>' + marker.title + '</h6><div>' + item.address + '</div>';
                console.log(item.website);
                if( item.website ) {
                    l = l + '<a href="' + item.website + '" target="_blank" class="btn btn-small">Visit Church Website <i class="fa fa-external-link"></i></a>';

                }

                infoWindow.close();
                infoWindow.setContent(l);
                infoWindow.open(marker.map, marker);
            });
        }

    }

    if( markercount > 1 )
        map.fitBounds(bounds);

}

// Loop through the results array and place a marker for each
// set of coordinates.
const eqfeed_callback = function (results) {
    for (let i = 0; i < results.features.length; i++) {
        const coords = results.features[i].geometry.coordinates;
        const latLng = new google.maps.LatLng(coords[1], coords[0]);

        new google.maps.Marker({
            position: latLng,
            map: map,
        });
    }
};

window.initMap = initMap;
window.eqfeed_callback = eqfeed_callback;
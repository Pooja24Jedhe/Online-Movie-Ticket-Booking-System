function checklogin(){
	if(username=="pooja" && password=="123"){
		alert("Login successfully. Welcome to CineLite.");
	}else{
	alert("Invalid username or password");
	}
}

$('.owl-carousel').owlCarousel({
    loop:true,
    margin:10,
    nav:true,
    responsive:{
        0:{
            items:1
        },
        576:{
            items:2
        },
        992:{
            items:3
        },
        1040:{
            items:4
        }
    }
})

var myCarousel = document.querySelector('#carouselExampleIndicators')
var carousel = new bootstrap.Carousel(myCarousel, {
  interval: 3000,  // 3 seconds
  ride: 'carousel'
})



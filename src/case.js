import './style.css'

// Footer year
document.getElementById('year').textContent = new Date().getFullYear()

// Header border once the page is scrolled
const header = document.querySelector('.site-header')
const onScroll = () => header.classList.toggle('is-scrolled', window.scrollY > 8)
onScroll()
window.addEventListener('scroll', onScroll, { passive: true })

import './style.css'

document.documentElement.classList.add('js')

// Footer year
document.getElementById('year').textContent = new Date().getFullYear()

// Mobile menu
const toggle = document.querySelector('.nav-toggle')
const links = document.getElementById('nav-links')
const toggleLabel = toggle.querySelector('.sr-only')

function setMenu(open) {
  toggle.setAttribute('aria-expanded', String(open))
  links.classList.toggle('is-open', open)
  toggleLabel.textContent = open ? 'Close menu' : 'Open menu'
}

toggle.addEventListener('click', () => {
  setMenu(toggle.getAttribute('aria-expanded') !== 'true')
})
links.addEventListener('click', (e) => {
  if (e.target.closest('a')) setMenu(false)
})
document.addEventListener('keydown', (e) => {
  if (e.key === 'Escape') setMenu(false)
})

// Header shadow once the page is scrolled
const header = document.querySelector('.site-header')
const onScroll = () => header.classList.toggle('is-scrolled', window.scrollY > 8)
onScroll()
window.addEventListener('scroll', onScroll, { passive: true })

// Highlight the nav link of the section in view
const navAnchors = [...links.querySelectorAll('a[href^="#"]')]
const sectionObserver = new IntersectionObserver(
  (entries) => {
    entries.forEach((entry) => {
      if (!entry.isIntersecting) return
      navAnchors.forEach((a) =>
        a.classList.toggle('is-active', a.getAttribute('href') === `#${entry.target.id}`),
      )
    })
  },
  { rootMargin: '-45% 0px -50% 0px' },
)
document.querySelectorAll('main section[id]').forEach((s) => sectionObserver.observe(s))

// Fade sections in as they scroll into view
const revealObserver = new IntersectionObserver(
  (entries, obs) => {
    entries.forEach((entry) => {
      if (entry.isIntersecting) {
        entry.target.classList.add('is-visible')
        obs.unobserve(entry.target)
      }
    })
  },
  { threshold: 0.12 },
)
document.querySelectorAll('.reveal').forEach((el) => revealObserver.observe(el))

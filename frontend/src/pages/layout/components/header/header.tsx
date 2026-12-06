import { NavLink } from "react-router"

import reactLogo from "@/assets/react.svg"
import useAuth from "@/context/auth-provider/use-auth"
import LoginButton from "@/pages/layout/components/header/components/login-button"
import ThemeToggle from "@/pages/layout/components/header/components/theme-toggle"
import { ROUTES } from "@/shared/config/routes"

const navigation = [
  { link: ROUTES.FORM, name: "form", protected: true },
  { link: ROUTES.PDF, name: "pdf", protected: true },
  { link: ROUTES.BLOG, name: "blog", protected: false },
]

function Header() {
  const { user, isAuthenticated } = useAuth()

  return (
    <header className="flex gap-4 p-2">
      <NavLink to={ROUTES.HOME}>
        <img src={reactLogo} alt="logo" />
      </NavLink>
      <ul className="flex items-center gap-4">
        {navigation.map(navItem => {
          if (navItem.protected && !isAuthenticated) {
            return null
          }

          return (
            <li key={navItem.link}>
              <NavLink to={navItem.link}>{navItem.name}</NavLink>
            </li>
          )
        })}
      </ul>
      <div className="ml-auto flex items-center gap-4">
        {isAuthenticated && user && <span>{user.username}</span>}
        <ThemeToggle />
      </div>
      <LoginButton />
    </header>
  )
}

export default Header

/// <reference types="vite/client" />

// To see this message, add the following to the `<head>` section in your
// views/layouts/application.html.erb
//
//    <%= vite_client_tag %>
//    <%= vite_javascript_tag 'application' %>
console.log('Vite ⚡️ Rails')

// If using a TypeScript entrypoint file:
//     <%= vite_typescript_tag 'application' %>
//
// If you want to use .jsx or .tsx, add the extension:
//     <%= vite_javascript_tag 'application.jsx' %>

console.log('Visit the guide for more information: ', 'https://vite-ruby.netlify.app/guide/rails')

// Example: Load Rails libraries in Vite.

import * as Turbo from '@hotwired/turbo';
Turbo.start()
// Stimulus
import { Application } from "@hotwired/stimulus"
const application = Application.start()

// ネストしたコントローラーも認識するためのヘルパーを使用して登録
import { registerControllers } from 'stimulus-vite-helpers'
const controllers = import.meta.glob('../**/*_controller.(ts|js)', { eager: true })
registerControllers(application, controllers)

//
// import ActiveStorage from '@rails/activestorage'
// ActiveStorage.start()
//
// // Import all channels.
// const channels = import.meta.globEager('./**/*_channel.js')

// Example: Import a stylesheet in app/frontend/index.css
// import '~/index.css'

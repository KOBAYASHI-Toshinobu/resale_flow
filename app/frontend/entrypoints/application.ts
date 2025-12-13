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
//
// import * as Turbo from '@hotwired/turbo'
// Turbo.start()
//
// import ActiveStorage from '@rails/activestorage'
// ActiveStorage.start()
//
// // Import all channels.
// const channels = import.meta.globEager('./**/*_channel.js')

// Example: Import a stylesheet in app/frontend/index.css
// import '~/index.css'

// @ts-ignore: Type declarations for '@hotwired/turbo' not found
import * as Turbo from '@hotwired/turbo';
Turbo.start()
// Stimulus
import { Application } from "@hotwired/stimulus"
// import { registerControllers } from 'stimulus-vite-helpers';

const stimulusApp = Application.start();

// auto-register controllers from app/frontend/controllers
const modules = import.meta.glob('../controllers/**/*_controller.(ts|js)', { eager: true })
Object.entries(modules).forEach(([path, module]) => {
	// filename like '../controllers/dropdown_controller.ts' -> dropdown
	const name = path.split('/').pop()!.replace(/_controller\.(ts|js)$/, '')
	// @ts-ignore
	stimulusApp.register(name.replaceAll("_", "-"), module.default)
})

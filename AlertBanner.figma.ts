// url=https://www.figma.com/design/zcZMsv8jAbCNhcRvlkMPI0/?node-id=2827-30088
// source=TEST.drweb/AlertBanner.swift
// component=AlertBanner
import figma from 'figma'

const instance = figma.selectedInstance
const message = instance.findText('Проверьте ваше интернет соединение и попробуйте снова')
const controls = instance.getEnum('State', {
    'Simple': '.none',
    'Can Close': '.dismiss(onDismiss: { })',
    'With Button': '.action(title: "Повторить", perform: { }, onDismiss: { })',
})

export default {
    example: figma.code`AlertBanner(message: ${JSON.stringify(message.textContent)}, controls: ${controls})`,
    id: 'alert-banner',
    imports: ['import SwiftUI'],
    metadata: { nestable: true }
}

// url=https://www.figma.com/design/zcZMsv8jAbCNhcRvlkMPI0/?node-id=2336-3814
// source=TEST.drweb/NavigationHeader.swift
// component=NavigationHeader
import figma from 'figma'

const instance = figma.selectedInstance
const title = instance.findText('Page name')
const onBack = instance.getEnum('Back', { Yes: '{ }', No: 'nil' })

export default {
    example: figma.code`NavigationHeader(title: ${JSON.stringify(title.textContent)}, onBack: ${onBack})`,
    id: 'navigation-header',
    imports: ['import SwiftUI'],
    metadata: { nestable: true }
}

// url=https://www.figma.com/design/zcZMsv8jAbCNhcRvlkMPI0/?node-id=2336-3848
// source=TEST.drweb/SideMenuItem.swift
// component=SideMenuItem
import figma from 'figma'

const instance = figma.selectedInstance
const state = instance.getEnum('State', {
    'default': '.normal',
    'hover': '.hovered',
    'active': '.selected',
})
const label = instance.findText('Label')

export default {
    example: figma.code`SideMenuItem(title: "${label.type === 'TEXT' ? label.textContent : 'Label'}", symbol: "square.dashed", state: ${state}, showsIndicator: true) {}`,
    id: 'side-menu-item',
    imports: ['import SwiftUI'],
    metadata: { nestable: true }
}

// url=https://www.figma.com/design/zcZMsv8jAbCNhcRvlkMPI0/?node-id=2336-3827
// source=TEST.drweb/NotificationIcon.swift
// component=NotificationIcon
import figma from 'figma'

const instance = figma.selectedInstance
const argumentsForState = instance.getEnum('state', {
    'default': '',
    'new notification': 'hasUnreadNotifications: true',
    'press': 'isPressed: true',
    'press new notification': 'hasUnreadNotifications: true, isPressed: true',
})

export default {
    example: figma.code`NotificationIcon(${argumentsForState})`,
    id: 'notification-icon',
    imports: ['import SwiftUI'],
    metadata: { nestable: true }
}

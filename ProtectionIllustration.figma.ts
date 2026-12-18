// url=https://www.figma.com/design/zcZMsv8jAbCNhcRvlkMPI0/?node-id=3174-25143
// source=TEST.drweb/ProtectionIllustration.swift
// component=ProtectionIllustration
import figma from 'figma'
const state = figma.selectedInstance.getEnum('Property 1', { ok: '.ok', warning: '.warning' })
export default { example: figma.code`ProtectionIllustration(state: ${state})`, id: 'protection-illustration', imports: ['import SwiftUI'], metadata: { nestable: true } }

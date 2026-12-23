Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2019606A31A
	for <kexec@archiver.kernel.org>; Wed, 23 Dec 2026 19:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ucH871m2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfYFF+P1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J9FJoBslCsZjsPx8pBH7aAASU2NsFoZbgej0ezeu6Io=; b=ucH871m2CBMZmU
	ru+EvFFyg1we7rZQUZds/J4cv0Z3mYSJg0l5jH5l54EEsxeRpMbONPH6C0a0IXx8lOrZQTLA+9ppR
	DJlui/Kx1MnDHNVR90Zgbb3tfrQjvH9o3pvVFUFJ+rZhXNUiCEGO789HudSxUwGFL/EqxPSA+8jPf
	fjJNbzDTKS3JJW3fppNrKBMkdEJJNtnMbXGDiTtlN/oA8+2lsYpm2saf95fZGcpk+5KloMFbNgkD/
	tHl6QkRK0PpMjdfzQSAsoiOi/WpQgUHkHI4J3jyxB70x6682xqvuPGxptog0M2FaqozioM51cleU9
	L8NMnsbMBSzLud4zNF7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgSTE-0000000E3rG-15X7;
	Wed, 23 Dec 2026 19:57:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgSTD-0000000E3r5-1bgo
	for kexec@lists.infradead.org;
	Wed, 23 Dec 2026 19:57:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BEA6044997;
	Wed, 23 Dec 2026 19:57:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 306401F000D9;
	Wed, 23 Dec 2026 19:57:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798055874;
	bh=J9FJoBslCsZjsPx8pBH7aAASU2NsFoZbgej0ezeu6Io=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VfYFF+P1XFfKvyoQ31+4tnciMClEp7vS2D0uJtk/xJskedbQcHiTQmTGpUGVyOtCM
	 pWNQ42u9nURgu17CHPtq/N0lZBr5TfqjyA3cAEW/SZ0eYw5a5G5TUS+qCW9etxhtMo
	 Dz0O4D71VzwGii+zBh0YCsOFmLbWL9TCbm+911qdwY2th0U//wmqeP3yDxt2eKWLdL
	 RHP1/74i4k5oU5GeBtt3ySe7YkQBJMyf/XMbKjWPNGfBnyQVVd9W5KAO4bHRk5iyuC
	 KT4L9uAPOHAx0oiNi1X46ZyU4RoMibWebd9oKgl4Mt8KZITCtsiYXYglWGgj9ccjHH
	 UBRrf/Pai66YA==
Message-ID: <sashiko-outbox-286555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] x86/apic: Do not re-enable the local APIC of a
 non-BSP CPU in disconnect_bsp_APIC()
To: =?utf-8?b?Qm9nZGFuIENvZHJlcyAoV2luZCBSaXZlcik=?= <bogdan.codres@windriver.com>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org
Cc: "Joerg Roedel" <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, "Baoquan He" <baoquan.he@linux.dev>, kexec@lists.infradead.org
In-Reply-To: <20261223192511.878663-1-bogdan.codres@windriver.com>
References: <20261223105808.826663-1-bogdan.codres@windriver.com>
 <20261223192511.878663-1-bogdan.codres@windriver.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 19:57:53 +0000
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] x86/apic: disconnect_bsp_APIC() breaks Virtual Wire B on
  non-BSP CPUs
- [Low] x86/apic: Fixes trailer points to wrong commit for
  disconnect_bsp_APIC()
--

commit 57c8144c43b94d0d7080abc37ab70dcb31e07e4b
Author: Bogdan Codres <bogdan.codres@windriver.com>

> x86/apic: Do not re-enable the local APIC of a non-BSP CPU in disconnect_=
bsp_APIC()
>
> disconnect_bsp_APIC() is called by restore_boot_irq_mode() in the crash,
> reboot and kexec paths, either from native_restore_boot_irq_mode() or,
> with interrupt remapping, from irq_remapping_restore_boot_irq_mode(). It
> runs on whichever CPU runs that path. It software-enables the local APIC
> again and sets up LINT0 and LINT1 for virtual wire mode, which only
> makes sense on the BSP.
>
> After a crash on a CPU which is not the BSP, the kdump kernel is entered
> on that CPU with its local APIC enabled. The devices of the crashed
> kernel are still running, and with interrupt remapping the capture
> kernel inherits the old remapping table, so their MSIs are delivered to
> the capture kernel as fixed interrupts before it has set up the local
> APIC. Vectors 0x30-0x3f are mapped to the legacy 8259A at that point.
> Its handler, mask_and_ack_8259A(), only acknowledges the 8259A and never
> the local APIC. A device vector in that range therefore stays in the
> ISR, and it blocks the timer vector 0x30 which check_timer() uses.
>
> On a Dell PowerEdge R760 (Sapphire Rapids, x2APIC, VT-d interrupt
> remapping, kdump command line "reset_devices nr_cpus=3D1 irqpoll") this
> makes the capture kernel panic when the crash happens on logical CPU 64,
> the SMT sibling of the BSP (APIC ID 1, the capture kernel reports "Boot
> CPU APIC ID not the first enumerated APIC ID: 1 !=3D 0"):
>
>   spurious 8259A interrupt: IRQ15
>   spurious 8259A interrupt: IRQ14
>   APIC: Stale ISR: ...
>   ..TIMER: vector=3D0x30 apic1=3D0 pin1=3D2 apic2=3D-1 pin2=3D-1
>   Kernel panic - not syncing: timer doesn't work through
>   Interrupt-remapped IO-APIC
>
> The vectors left in the ISR (0x31, 0x3b, 0x3e) belong to Intel ice
> network queue interrupts which the crashed kernel had on that CPU.
> Whether a crash on CPU 64 fails depends on which device vectors that CPU
> holds in the range 0x30-0x3f and on timing.
>
> Do nothing in disconnect_bsp_APIC() on a CPU which is not the BSP, and
> leave its local APIC as lapic_shutdown() left it. The BSP is identified
> with the BSP flag in MSR_IA32_APICBASE, the flag check_for_real_bsp()
> uses, so this also holds when the crashing kernel is itself a kexec'ed
> kernel booted on a CPU other than CPU 0. If the CPU has no such MSR or
> it cannot be read, keep the previous behaviour. The 32-bit PIC mode
> (IMCR) path is not changed, as it does not depend on the CPU.
>
> This does not change crashes on the BSP itself. There the local APIC
> has to stay enabled for virtual wire mode.
>
> Testing: on a Dell PowerEdge R760 with a 6.18.59 PREEMPT_RT kernel, a
> crash (sysrq-c) on logical CPU 64 made the capture kernel panic in 8 out
> of 8 attempts in one IRQ layout before this change. Skipping the restore
> on non-BSP CPUs with an ftrace redirect saved a vmcore in 4 out of 4
> attempts on the same kernel. With this patch applied to 6.18.59 the
> capture kernel booted and saved its dump in 4 out of 4 crashes on CPU 64,
> and also in crashes on CPUs 0, 1, 16, 65 and 127. A kexec and a reboot
> worked. In the vmcore of one of the CPU 64 runs, that CPU held 15 device
> interrupt vectors in the range 0x30-0x3f. The IRQ layout of the kernel
> used for these runs differs from the one that failed, and the kernel
> without the patch was not run on it. The patch was only compile tested on
> current master (v7.5-rc1+), for x86_64 and i386, and not tested on AMD
> hardware or in a virtual machine.
>
> Fixes: 7c6d9f9785d1 ("x86, x2apic: use virtual wire A mode in disable_IO_=
APIC() with interrupt-remapping")
> Assisted-by: Kiro:claude-sonnet-5.5
> Signed-off-by: Bogdan Codres <bogdan.codres@windriver.com>

[Severity: Low]
Does the Fixes: tag point to the right commit?

7c6d9f9785d1 ("x86, x2apic: use virtual wire A mode in disable_IO_APIC()
with interrupt-remapping") only changed disable_IO_APIC() to pass
virt_wire_setup =3D 0 with interrupt remapping.  disconnect_bsp_APIC()
already software-enabled the local APIC on non-BSP CPUs before it.

The Virtual Wire teardown in disconnect_bsp_APIC() was introduced by:

  Fixes: 650927ef8ab1 ("[PATCH] kexec: x86: resture apic virtual wire mode =
on shutdown")
  Fixes: 208fb93162d5 ("[PATCH] kexec: x86_64: restore apic virtual wire mo=
de on shutdown")

> diff --git a/arch/x86/kernel/apic/apic.c b/arch/x86/kernel/apic/apic.c
> index 90025451ace2f..061fbbed3a6ab 100644
> --- a/arch/x86/kernel/apic/apic.c
> +++ b/arch/x86/kernel/apic/apic.c

[ ... ]

> @@ -2251,6 +2269,19 @@ void disconnect_bsp_APIC(int virt_wire_setup)
>  	}
>  #endif
> =20
> +	/*
> +	 * This is called on whichever CPU runs the crash, reboot or kexec
> +	 * path. Do not software-enable the local APIC of a CPU which is not
> +	 * the BSP. The devices of the old kernel may still raise interrupts,
> +	 * and the next kernel, entered on this CPU, would take them before it
> +	 * has set up its local APIC. The vectors 0x30-0x3f are handled as
> +	 * legacy 8259A interrupts at that point, which never EOI the local
> +	 * APIC, so a vector in that range stays in service and blocks the
> +	 * timer vector 0x30.
> +	 */
> +	if (!apic_cpu_is_bsp())
> +		return;
> +
>  	/* Go back to Virtual Wire compatibility mode */

[Severity: High]
Does returning early unconditionally on non-BSP CPUs break Virtual Wire B
(virt_wire_setup !=3D 0)?

On systems without interrupt remapping where the 8259A is routed through
an IO-APIC pin (ioapic_i8259.pin !=3D -1), a crash or kexec on a non-BSP CPU
runs lapic_shutdown() -> apic_soft_disable() and then
native_restore_boot_irq_mode().

native_restore_boot_irq_mode() routes the IO-APIC ExtINT entry to
read_apic_id() on the calling CPU and relies on disconnect_bsp_APIC(1) to
re-enable APIC_SPIV_APIC_ENABLED.  Leaving the local APIC
software-disabled causes it to ignore ExtINT messages.

A second kernel relying on legacy 8259A timer interrupts (such as with
nolapic, where apic_intr_mode_init() stays in APIC_PIC without calling
setup_local_APIC()) will then miss them, and routing an active IO-APIC pin
to a software-disabled local APIC risks hangs on erratum AVR31 CPUs.

Should the !apic_cpu_is_bsp() early return only apply when virt_wire_setup
is zero?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223192511.8786=
63-1-bogdan.codres@windriver.com?part=3D1


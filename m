Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39AC6606A31A
	for <kexec@archiver.kernel.org>; Wed, 23 Dec 2026 11:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KQjh5K4f;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbNPxQer
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LRONaADNj6M12CZPEQ51Z2j/wnF4JFX82jyNO46Eo3E=; b=KQjh5K4fnnf/Rt
	VB8vIgohB2CzZnnPccD3JNmd6cNiifN1DeAjBlrcIm7yatmcep//KHYfmOH/Ikq670NTgHj3LRcnG
	Z0FjbWl9YIGBvunDWylvLsOIqaligY1c4wUqM7hOEFK0NOF66v1YWLc1g3zXpZUBgGvBPobzQjeSF
	QdPK2xzPIfx3Cv+677I3ei8XgJCEODAl0LJubqAsBzsm8VtyJBrVDOL/lI4/fl4Hqj56SDHYaxiMU
	9vrpwFTC43D6mTPjn0OVJLcI+GJNCJAV0aFKTYv4tL6X0fi+CuGhsMV75OSK4kKb0fQRXoAImNqt1
	ADgO1ErrlLYtW8Kiz5Aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgKF5-0000000D2IH-27AQ;
	Wed, 23 Dec 2026 11:10:47 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgKF4-0000000D2I9-1Lq8
	for kexec@lists.infradead.org;
	Wed, 23 Dec 2026 11:10:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 71B836117B;
	Wed, 23 Dec 2026 11:10:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9832B1F000DA;
	Wed, 23 Dec 2026 11:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024245;
	bh=LRONaADNj6M12CZPEQ51Z2j/wnF4JFX82jyNO46Eo3E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AbNPxQerQWNun26Ybn4zXhKgZdFlsuk1tpivmXXPXzMemrpm/gG630vqwadZM7Efd
	 57oudvMolsPTH5ifploGEBBOnbbceWj0oMvY6kDATzJNsOyBZK5uA1yVECc2kPuvlq
	 81E6ZTp47Y1B2Jscn5nuarO6MjM/aGoAq8Z+q/nVEPhkxj3AxCsqXfWnSaqvLaMqa4
	 yZ/fB2m3d2AA/lnjBdoigSFOYN0aC5tiBC3X1rkiCYTxMIqkY+M1iGzVQzbnqW/BUW
	 ec7SsIRiGjTNrVse+BUjo5WlsDwaqWItwO619ynR5APZ5ff7jbzFzyOexgqJhsHrEp
	 RJ/RGUVritA9A==
Message-ID: <sashiko-outbox-285956@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] iommu/irq_remapping: Do not enable virtual wire A on a
 non-BSP CPU
To: =?utf-8?b?Qm9nZGFuIENvZHJlcyAoV2luZCBSaXZlcik=?= <bogdan.codres@windriver.com>, "Joerg
 Roedel" <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin Murphy" <robin.murphy@arm.com>
Cc: x86@kernel.org, "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Baoquan
 He" <baoquan.he@linux.dev>, kexec@lists.infradead.org
In-Reply-To: <20261223105808.826663-1-bogdan.codres@windriver.com>
References: <20261223105808.826663-1-bogdan.codres@windriver.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:10:44 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] iommu/irq_remapping: native_restore_boot_irq_mode() left
  unguarded on non-BSP
- [Medium] iommu/irq_remapping: misdiagnosed LAPIC ISR leaves BSP
  crashes exposed
- [Low] iommu/irq_remapping: missing Fixes trailer for Virtual Wire A
  bug fix
--

commit 550861f41821b804f66ac026737b1b23e74374ca
Author: Bogdan Codres <bogdan.codres@windriver.com>

> iommu/irq_remapping: Do not enable virtual wire A on a non-BSP CPU
>
> When interrupt remapping is enabled, the crash, reboot and kexec paths
> reach irq_remapping_restore_boot_irq_mode() through
> restore_boot_irq_mode(). It calls disconnect_bsp_APIC(0), which
> software-enables the local APIC of the calling CPU and unmasks LINT0 as
> ExtINT (virtual wire A), so that the 8259A is wired to the CPU.
>
> That is only meaningful on the BSP. The hook runs on whichever CPU
> crashed, and nothing makes sure it is the BSP. After a crash on a
> non-BSP CPU, the kdump kernel is entered on that CPU with its local
> APIC enabled and LINT0 open to the 8259A, before the capture kernel has
> initialised the 8259A or its own local APIC.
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
> The 8259A had pending requests (IRR=3D0413) when the crash happened. Once
> virtual wire A delivers one of them as IRQ14, vector 0x3e stays in the
> local APIC ISR. It is in the same priority class as the timer vector
> 0x30 used by check_timer(), which then never sees a tick. The capture
> kernel enables interrupts before setup_local_APIC() can clear the ISR.
> No vmcore is saved.
>
> Do not call disconnect_bsp_APIC() on a CPU that is not the BSP. The BSP
> is identified with the BSP flag in MSR_IA32_APICBASE, the same flag
> check_for_real_bsp() uses, so this also holds when the crashing kernel
> is itself a kexec'ed kernel that was booted on a CPU other than CPU 0.
> If the MSR cannot be read, keep the previous behaviour. Virtual wire B
> in native_restore_boot_irq_mode() already uses the local APIC ID of the
> calling CPU and is not touched.
>
> Testing: on a Dell PowerEdge R760 with the 6.18.59 PREEMPT_RT kernel,
> crashing (sysrq-c) on logical CPU 64 made the capture kernel panic in 8
> out of 8 attempts in one IRQ layout. With this patch applied to 6.18.59,
> the same crash saved a vmcore 3 out of 3 times in that layout, and once
> in the other layout, which also saved a vmcore without the patch.
> Crashes on CPUs 0, 1, 16, 65 and 127, a kexec and a reboot behaved as
> before. Skipping the restore on non-BSP CPUs with an ftrace redirect gave
> the same result before this patch was written (4 out of 4). The patch
> was compile tested, but not booted, on current master (v7.5-rc1+).
>
> Assisted-By: Kiro (claude-opus-5.5)
>
> Signed-off-by: Bogdan Codres <bogdan.codres@windriver.com>

[Severity: Low]
This fixes a crash-dump boot panic when virtual wire A is enabled with
interrupt remapping.  Should it include a Fixes tag?

  Fixes: 7c6d9f9785d1 ("x86, x2apic: use virtual wire A mode in disable_IO_=
APIC() with interrupt-remapping")

> diff --git a/drivers/iommu/irq_remapping.c b/drivers/iommu/irq_remapping.c
> index 41bf65e4ea88f..b600ee94faf90 100644
> --- a/drivers/iommu/irq_remapping.c
> +++ b/drivers/iommu/irq_remapping.c

[ ... ]

> @@ -29,6 +30,27 @@ bool enable_posted_msi __ro_after_init;
>  static int disable_irq_remap;
>  static struct irq_remap_ops *remap_ops;
> =20
> +/*
> + * Virtual wire A software-enables the local APIC of the calling CPU aga=
in and
> + * unmasks LINT0 as ExtINT, which only makes sense on the BSP. The resto=
re
> + * hook is called on whichever CPU crashed, right before the jump into t=
he
> + * kdump kernel. Entering that kernel on any other CPU with the local AP=
IC
> + * enabled and LINT0 open lets legacy and device interrupts hit it befor=
e it
> + * has initialised the 8259A and its local APIC. A non-BSP CPU is better=
 left
> + * the way lapic_shutdown() left it; the kdump kernel sets up its own lo=
cal
> + * APIC.
> + */

[Severity: Medium]
Does skipping disconnect_bsp_APIC(0) only on non-BSP CPUs leave BSP crashes
exposed to the same stale local APIC ISR panic?

An 8259A ExtINT delivered over LINT0 bypasses the local APIC IRR and ISR
entirely.  In addition, 8259A IRR=3D0x0413 has neither bit 14 nor bit 15 set
while IMR is 0xffff, and mask_and_ack_8259A() only logs "spurious 8259A
interrupt" when the 8259A ISR bit is 0.

The latched vector 0x3e in the local APIC ISR must instead come from a
Fixed-mode interrupt, such as an in-flight PCI MSI accepted after
disconnect_bsp_APIC(0) re-enables APIC_SPIV_APIC_ENABLED following
lapic_shutdown().  Because init_IRQ() pre-maps vectors 0x30..0x3f to
i8259A_chip before setup_local_APIC() runs, mask_and_ack_8259A() handles
vector 0x3e without calling apic_eoi(), leaving the local APIC ISR bit set
and blocking the timer vector 0x30.

Since vector_configure_legacy() releases unused ISA vectors in 0x30..0x3f
on CPU 0 for dynamic PCI MSI allocation, crashing on the BSP still calls
disconnect_bsp_APIC(0) and can hit the exact same capture-kernel panic.

[ ... ]

> @@ -38,7 +60,8 @@ static void irq_remapping_restore_boot_irq_mode(void)
>  	 * As this gets called during crash dump, keep this simple for
>  	 * now.
>  	 */
> -	if (boot_cpu_has(X86_FEATURE_APIC) || apic_from_smp_config())
> +	if ((boot_cpu_has(X86_FEATURE_APIC) || apic_from_smp_config()) &&
> +	    irq_remapping_cpu_is_bsp())
>  		disconnect_bsp_APIC(0);
>  }

[Severity: Medium]
Should this BSP check live in disconnect_bsp_APIC() so that
native_restore_boot_irq_mode() is also covered?

When interrupt remapping is disabled and ioapic_i8259.pin =3D=3D -1,
native_restore_boot_irq_mode() skips the IO-APIC RTE setup and calls the
same disconnect_bsp_APIC(0) virtual wire A path unconditionally on non-BSP
CPUs.  Even when ioapic_i8259.pin !=3D -1, it still calls
disconnect_bsp_APIC(1), which re-enables APIC_SPIV_APIC_ENABLED and unmasks
LVT1 as NMI on a non-BSP CPU after lapic_shutdown().

Placing the guard in disconnect_bsp_APIC() covers both callers and avoids
duplicating x86 APIC BSP detection in drivers/iommu/.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223105808.8266=
63-1-bogdan.codres@windriver.com?part=3D1


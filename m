Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED261606A31A
	for <kexec@archiver.kernel.org>; Wed, 23 Dec 2026 23:18:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OzryqQ3a;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObPUqyL/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TYPmGbkSPpyIvw3NI8e/Jf4aa+P3P5XhNcE38YYsrZ8=; b=OzryqQ3aUBHi7J
	3QneinZHBBo0s8VEwwYzP0586xEcutTnBPGwu/cPxHPIyKhLSdNpvw3hKGJVCfVk4w4Ud06b+eD1O
	17GdG5v0PWm9p2Twd1Bwvi/WgUmM+tW7WokjGF4Uz2ynN7uyvJ1TFhDqoUfuhf9UHU98UZ+cbxDRm
	8PFixVn8PISwVFeJ3pjzF6Qa/Wltb4vf3DCEmS/g+CR+jyVonPjfV1oCqnSEZUa07EMFAinhacx48
	X/nH+68ToohOkUWYPuKuerErL1kybwRNRl4DeRlCr3DbRLkZ2UgIzCJRphMp95SdM5hP2xf8YchnL
	hk9aZBDB4qov1BJJDPCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgVb7-0000000EBpz-2Ppl;
	Wed, 23 Dec 2026 23:18:17 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgVb6-0000000EBpD-18b7
	for kexec@lists.infradead.org;
	Wed, 23 Dec 2026 23:18:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B5A6741441;
	Wed, 23 Dec 2026 23:18:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 214A51F000DA;
	Wed, 23 Dec 2026 23:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067895;
	bh=TYPmGbkSPpyIvw3NI8e/Jf4aa+P3P5XhNcE38YYsrZ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ObPUqyL/SK9dwC2nNKm5GYsrEAYIJycRNmVnUCxptFbxBoxeZJ3Nqu2872Ri5bCj8
	 3w40ZvAXlcNaSaAn0CgwdOEYlIqEZoxRe2X/5VWjKoYwJHxu60mu24NmLU8vnxdv+i
	 NXb53ZF8VxvKefDppxZW2Zy8T7FG6MvFVyU7KYOZtAn7pPHnjFdhDDwvexnDGQLp90
	 Xw372v+HpSDAI1OxO7sJAHL1xtt7BX7N3/TH6AdwMEabo9lKdfaOX9k80QmpKrCPfB
	 8GMpwhWEIyym1au0lmqp+Z+bUso47BJzfvQFF4HXm5jQhL5ZzqMv1aCiTRoP9scQBV
	 BNDCL5EZ2FT/Q==
Message-ID: <sashiko-outbox-286649@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] x86/apic: Do not use virtual wire A on a non-BSP CPU
 in disconnect_bsp_APIC()
To: =?utf-8?b?Qm9nZGFuIENvZHJlcyAoV2luZCBSaXZlcik=?= <bogdan.codres@windriver.com>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org
Cc: "Joerg Roedel" <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, "Baoquan He" <baoquan.he@linux.dev>, kexec@lists.infradead.org
In-Reply-To: <20261223230405.894532-1-bogdan.codres@windriver.com>
References: <20261223192511.878663-1-bogdan.codres@windriver.com>
 <20261223230405.894532-1-bogdan.codres@windriver.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 23:18:14 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] x86/apic: disconnect_bsp_APIC() breaks KVM 8259A delivery
  with nolapic
- [Medium] x86/apic: disconnect_bsp_APIC() leaves SPIV enabled on 32-bit
  x86 non-BSP
--

commit 18e74f1321243edc97017b1c2bf2077313ff409b
Author: Bogdan Codres <bogdan.codres@windriver.com>

x86/apic: Do not use virtual wire A on a non-BSP CPU in disconnect_bsp_APIC=
()

This commit adds an early return in disconnect_bsp_APIC() so that virtual
wire A is skipped on non-BSP CPUs, identified via the BSP flag in
MSR_IA32_APICBASE.

> diff --git a/arch/x86/kernel/apic/apic.c b/arch/x86/kernel/apic/apic.c
> index 90025451ace2f..1650aa3c2ced8 100644
> --- a/arch/x86/kernel/apic/apic.c
> +++ b/arch/x86/kernel/apic/apic.c

[ ... ]

> @@ -2251,6 +2269,24 @@ void disconnect_bsp_APIC(int virt_wire_setup)
>  	}
>  #endif
> =20
> +	/*
> +	 * This is called on whichever CPU runs the crash, reboot or kexec
> +	 * path. Virtual wire A wires the 8259A to LINT0 of the BSP. Do not
> +	 * software-enable the local APIC of a CPU which is not the BSP for it.
> +	 * The devices of the old kernel may still raise interrupts, and the
> +	 * next kernel, entered on this CPU, would take them before it has set
> +	 * up its local APIC. The vectors 0x30-0x3f are handled as legacy 8259A
> +	 * interrupts at that point, which never EOI the local APIC, so a
> +	 * vector in that range stays in service and blocks the timer vector
> +	 * 0x30.
> +	 *
> +	 * Virtual wire B routes the 8259A through the IO-APIC to the calling
> +	 * CPU, which needs its local APIC enabled to take the ExtINT. Keep that
> +	 * working on any CPU.
> +	 */
> +	if (!virt_wire_setup && !apic_cpu_is_bsp())
> +		return;

[Severity: Medium]
Can this early return break legacy 8259A interrupt delivery in KVM guests
booting a kexec or kdump kernel with nolapic on a non-BSP vCPU?

KVM's emulated 8259A in pic_unlock() routes ExtINT interrupts to any vCPU
where kvm_apic_accept_pic_intr() returns true, without checking
MSR_IA32_APICBASE_BSP.  That requires either a hardware-disabled local APIC
or an unmasked APIC_LVT0 in APIC_MODE_EXTINT.

On x86_64, lapic_shutdown() masks APIC_LVT0 in clear_local_APIC() while
keeping MSR_IA32_APICBASE_ENABLE set.  Returning early leaves LVT0 masked,
and a second kernel booted with nolapic stays in APIC_PIC mode without
unmasking it, so 8259A interrupts including PIT IRQ0 are lost and boot hang=
s.

[Severity: Medium]
Does this still leave APIC_SPIV_APIC_ENABLED set on CONFIG_X86_32 SMP
systems?

On 32-bit x86, lapic_shutdown() calls clear_local_APIC() instead of
disable_local_APIC() when enabled_via_apicbase is 0, which is the normal
case when the BIOS enabled the local APIC.

Because clear_local_APIC() never clears APIC_SPIV_APIC_ENABLED (only
apic_soft_disable() does), returning early here still enters the capture
kernel with the local APIC software-enabled and exposed to the same
stale-ISR failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223230405.8945=
32-1-bogdan.codres@windriver.com?part=3D1


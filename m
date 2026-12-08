Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D67C606A31D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 06:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nrySaXQH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAnUgFlT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/HLz0Gj15g0Fclcmjf1n/8eXKuK8ceTlgw4IPIwFYhM=; b=nrySaXQHabgsUF
	Gnfbp2fEW7+cktETJc4Cjhb1QqiDdhg+OUd50DRXo1qYn0HsecQ7xlchKgQzunN7FgiYsjtVT34kn
	7DMoOjtQI/tCSdsjLCEmBCUTtU2p5LgMGmmZQrBthMYgZNRVyk3MZebUYVGBbk2UmLwfxSslmLuBD
	8fxkePTEB/47DqC1KBfKlALXtZvOfn1/9oayrDX+QkjOPeVrUS0s1vkT6BICe6B5BLrpxFhi20SBW
	gkGiiPCgNVDnoCJATcBfBuJ6pqIySiFMaZgNZ8mHPkc813QlFbxUmuWTI8qd/EK6Susd84NApGv4e
	Zm4Cx+qgGszG59Z9jqNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaoye-00000008K8a-0bYf;
	Tue, 08 Dec 2026 06:47:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaoyd-00000008K8N-2c27
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 06:47:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0C7A442BA1;
	Tue,  8 Dec 2026 06:47:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A5FA1F00936;
	Tue,  8 Dec 2026 06:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796712422;
	bh=/HLz0Gj15g0Fclcmjf1n/8eXKuK8ceTlgw4IPIwFYhM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CAnUgFlTf8rYJbEvYh8DUVWtGvVijAd9Bx6Rv0DsAjLpB4dOjAhTUWwOJZWYnJtfV
	 mKb/6ypNTUs2U8g0z/j1kFxjOmIqjgvZidTl0zAys2lM2fbm64Nm6PFwSej6wmAPGp
	 XfXV72fTS8owXHlkHZMwNO0EyVJ2s7kSxZFcpRRBCC8LiWPQnSHTHZHFVWwxFnlOsZ
	 QH1HWml9q+ni1wQCLjabWVFg/2gmN6kCwzzRRSU38TI4SZdoM6xMvyPBRWee7VAhxk
	 OTzk4JC8KtHuXhiHgmSFCluOo8PH+Dp0+L32PAkglXdlJlJSrgPslxmeCxMvqLFEHX
	 Dv5l2sbWYh0Lg==
Message-ID: <sashiko-outbox-255884@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] powerpc/crash: Remove obsolete update_crash_fdt()
To: "Srikar Dronamraju" <srikar@linux.ibm.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Nicholas Piggin" <npiggin@gmail.com>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>
Cc: "Sourabh Jain" <sourabhjain@linux.ibm.com>, "Dave Young" <ruirui.yang@linux.dev>, "Hari
 Bathini" <hbathini@linux.ibm.com>, kexec@lists.infradead.org
In-Reply-To: <20261208062522.536576-11-srikar@linux.ibm.com>
References: <20261208062522.536576-7-srikar@linux.ibm.com>
 <20261208062522.536576-11-srikar@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 06:47:02 +0000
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] powerpc/pseries: wrong include order breaks build in
  hotplug-cpu.c
- [Medium] powerpc/crash: removing update_crash_fdt() exposes
  kexec_trylock() FDT loss
--

commit b2f77e4f9bd512b7fb99e4ffa4788a26f61fe635
Author: Srikar Dronamraju <srikar@linux.ibm.com>

powerpc/crash: Remove obsolete update_crash_fdt()

This commit removes update_crash_fdt() and get_fdt_index() from
arch/powerpc/kexec/crash.c and turns CPU hotplug events in
arch_crash_handle_hotplug_event() into a no-op, relying on
crash_update_fdt() during DLPAR CPU hotplug instead.

> diff --git a/arch/powerpc/kexec/crash.c b/arch/powerpc/kexec/crash.c
> index 775895f310379..c965cbc619375 100644
> --- a/arch/powerpc/kexec/crash.c
> +++ b/arch/powerpc/kexec/crash.c

[ ... ]

> @@ -639,11 +577,12 @@ void arch_crash_handle_hotplug_event(struct kimage =
*image, void *arg)
> =20
>  	switch (image->hp_action) {
>  	case KEXEC_CRASH_HP_REMOVE_CPU:
> -		return;
> -
>  	case KEXEC_CRASH_HP_ADD_CPU:
> -		update_crash_fdt(image);
> -		break;
> +		/*
> +		 * /cpus device-tree nodes only change via DLPAR, which is
> +		 * handled directly by crash_update_fdt().
> +		 */
> +		return;
> =20
>  	case KEXEC_CRASH_HP_REMOVE_MEMORY:
>  	case KEXEC_CRASH_HP_ADD_MEMORY:

[Severity: Medium]
Can removing update_crash_fdt() leave a newly DLPAR-added CPU permanently
missing from the crash kernel FDT when kexec_trylock() contends?

In kernel/crash_core.c, __crash_hotplug_lock is static and is never acquired
by kexec_file_load() or do_kexec_load(), despite the comment in
crash_update_fdt().  Previously, dlpar_online_cpu() followed up with
KEXEC_CRASH_HP_ADD_CPU and rebuilt /cpus via update_crash_fdt() once
__kexec_lock was released.

CPU0                                CPU1
kexec_file_load(KEXEC_FILE_ON_CRASH)
  kexec_trylock()
  setup_new_fdt_ppc64()
    /* snapshots old /cpus */
                                    dlpar_cpu_add()
                                      pseries_cpuhp_attach_nodes()
                                        pseries_add_processor()
                                          crash_update_fdt()
                                            crash_hotplug_lock()
                                            kexec_trylock()  <-- fails
  kexec_crash_image =3D image
  kexec_unlock()
                                      dlpar_online_cpu()
                                        KEXEC_CRASH_HP_ADD_CPU  <-- no-op

With KEXEC_CRASH_HP_ADD_CPU skipped, that dropped incremental update is nev=
er
recovered.  If the kernel later panics on any thread of the missing core, t=
he
kdump capture kernel hits a BUG during early boot and fails to collect a du=
mp.

Separately, crash_update_fdt() logs pr_err() unconditionally on
kexec_trylock() failure without checking kexec_in_progress, unlike
crash_handle_hotplug_event().

[Severity: High]
Does the include order added in earlier commit "powerpc/pseries: Update cra=
sh
FDT on DLPAR CPU add/remove" break the build of
arch/powerpc/platforms/pseries/hotplug-cpu.c?

arch/powerpc/platforms/pseries/hotplug-cpu.c:
    #include <linux/crash_core.h>
    #include <asm/prom.h>
    #include <asm/rtas.h>
    #include <asm/firmware.h>
    #include <asm/machdep.h>
    #include <asm/kexec.h>

Under CONFIG_PPC64, CONFIG_CRASH_DUMP, and CONFIG_CRASH_HOTPLUG, including
linux/crash_core.h before asm/kexec.h (without linux/kexec.h beforehand)
causes linux/crash_core.h to emit static inline fallbacks for
arch_crash_handle_hotplug_event(), arch_crash_hotplug_support(), and
arch_crash_update_fdt().  asm/kexec.h then declares non-static prototypes f=
or
the same functions, failing compilation.

Including linux/kexec.h or moving asm/kexec.h before linux/crash_core.h
avoids the redeclaration error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208062522.5365=
76-7-srikar@linux.ibm.com?part=3D4


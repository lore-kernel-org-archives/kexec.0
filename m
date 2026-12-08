Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A72C606A330
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 06:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=punYk2Fy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOyHs2KI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5zvNNTROt0fVb8pncVwL5XNjmq1uawc7l+N6VbCap0w=; b=punYk2FyyCX8yI
	eA7FwdEHf3jLx34xrODxP8KAM7jIDyirJ44LV2oMZnldh5w5Us9Hs8/6tqQETKsJ4nJIc+6zoTb/S
	uZ2A+xptUbmvTnfdar2IGB+06Ady3ZO0HUmYkG7ZoArXnnaQ5fIOR3ieD6MPHUtIMaYIHFyb5OrHF
	rICd+YoWu2fY9uWh6gonMH8nyuFbX6H6zEXi1kYIaAeIbPFpc5FlkAg1ZAZ89Yfff/16HMobQjJzM
	hQ9g88E7OI7Rg7R7F0zSAchriBBhphFfmUlH3GBXVOdUZ8BWlkXGpDMAy3YLIXOsgA5j63Gw+qhH4
	zsQeYzBL30ULdXB/EJFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xap1Y-00000008KLn-1P9i;
	Tue, 08 Dec 2026 06:50:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xap1U-00000008KLF-1hgG
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 06:50:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1BC3B43747;
	Tue,  8 Dec 2026 06:50:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B3B11F0092B;
	Tue,  8 Dec 2026 06:49:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796712600;
	bh=5zvNNTROt0fVb8pncVwL5XNjmq1uawc7l+N6VbCap0w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZOyHs2KI0qIB5atT3kNYsX+QrCGxEu3zKybFzhm5heEXs8WFro86JW6xYJmH7Y+yF
	 cIFuEJ5xrMC+Qq+rFU3Ld4SonAsczpeRexaOOiMShb24/DR8fDl4sOyJoWGMhyGWr5
	 fxyTwGCuj8VJSLCn6cWLXZcPl8su38M+Iylrc2kPbIzmLpz6sP1WAinwD9QvF7sJwY
	 Dv54rRlJ/gqb6kPSgjT3ZNs2HDon3iOFCA3lGQ4IjBQyiIZRS9P63C6XnSJtXq5C8a
	 768rXnpKyf5y2SWobfE6hye2P2wfc3fIhfMR7C2OCiZtqXR6eS5fajz7rCceowchuJ
	 hQ3CApGS4aecQ==
Message-ID: <sashiko-outbox-255887@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] powerpc/pseries: Update crash FDT on DLPAR CPU
 add/remove
To: "Srikar Dronamraju" <srikar@linux.ibm.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Nicholas Piggin" <npiggin@gmail.com>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>
Cc: "Sourabh Jain" <sourabhjain@linux.ibm.com>, "Dave Young" <ruirui.yang@linux.dev>, "Hari
 Bathini" <hbathini@linux.ibm.com>, kexec@lists.infradead.org
In-Reply-To: <20261208062522.536576-10-srikar@linux.ibm.com>
References: <20261208062522.536576-7-srikar@linux.ibm.com>
 <20261208062522.536576-10-srikar@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 06:49:59 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] powerpc/pseries: build failure from crash_core.h before
  asm/kexec.h
- [Medium] powerpc/kexec: missing FDT segment bounds check in
  get_fdt_index()
- [Medium] crash: crash_update_fdt() drops FDT updates racing with kexec
  load
- [Medium] powerpc/pseries: unlocked crash_update_fdt() in
  pseries_remove_processor()
--

commit 3cdd67d943f6f3d5e4220aedae737a1c3f699273
Author: Srikar Dronamraju <srikar@linux.ibm.com>

powerpc/pseries: Update crash FDT on DLPAR CPU add/remove

This commit invokes crash_update_fdt() from pseries_add_processor() and
pseries_remove_processor() so the crash kernel FDT is updated when CPU
cores are added to or removed from the partition via DLPAR.

> diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/=
platforms/pseries/hotplug-cpu.c
> index 9c23d234b4e1f..6fd0050d8bc1e 100644
> --- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
> +++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> @@ -23,10 +23,12 @@
>  #include <linux/cpu.h>
>  #include <linux/of.h>
>  #include <linux/slab.h>
> +#include <linux/crash_core.h>
>  #include <asm/prom.h>
>  #include <asm/rtas.h>
>  #include <asm/firmware.h>
>  #include <asm/machdep.h>
> +#include <asm/kexec.h>
>  #include <asm/vdso_datapage.h>
>  #include <asm/xics.h>
>  #include <asm/xive.h>

[Severity: High]
Does including linux/crash_core.h before asm/kexec.h break the build when
CONFIG_CRASH_DUMP and CONFIG_CRASH_HOTPLUG are enabled on PPC64?

Without linux/kexec.h included earlier, linux/crash_core.h emits static
inline fallbacks for arch_crash_handle_hotplug_event(),
arch_crash_update_fdt(), and arch_crash_hotplug_support().

asm/kexec.h then declares non-static prototypes for those same three
functions, causing a compilation error on standard ppc64 pseries builds.

Including linux/kexec.h before linux/crash_core.h (while retaining
asm/kexec.h for CONFIG_KEXEC_CORE=3Dn builds that still reference struct
ppc_crash_fdt_arg) would avoid the conflict.

[ ... ]

> @@ -281,6 +284,9 @@ static int pseries_add_processor(struct device_node *=
np)
>  	}
> =20
>  out:
> +	if (!rc)
> +		crash_update_fdt(&arg);
> +
>  	cpu_maps_update_done();
>  	free_cpumask_var(cpu_mask);
>  	return rc;

[Severity: Medium]
Can crash_update_fdt() read and write past the loaded crash FDT segment?

This path calls arch_crash_update_fdt() -> get_fdt_index() in
arch/powerpc/kexec/core_64.c, which does not check segment[i].memsz before
inspecting or returning the FDT:

arch/powerpc/kexec/core_64.c:get_fdt_index() {
	for (i =3D 0; i < image->nr_segments; i++) {
		fdt =3D __va((void *)image->segment[i].mem);
		if (fdt_check_header(fdt) =3D=3D 0)
			return i;
	}
}

If kexec_load() loads an FDT segment with KEXEC_CRASH_HOTPLUG_SUPPORT
whose header totalsize exceeds image->segment[i].memsz, fdt_splice_()
bounds in-place updates only by fdt_totalsize(fdt).  A DLPAR CPU add or
remove can then corrupt memory past the FDT segment and crashk_res.end.

Verifying image->segment[i].memsz >=3D sizeof(struct fdt_header) before
fdt_check_header() and requiring fdt_totalsize(fdt) <=3D
image->segment[i].memsz in get_fdt_index() would prevent this.

[Severity: Medium]
Will crash_update_fdt() drop CPU FDT updates when racing with a concurrent
crash kernel load?

crash_update_fdt() in kernel/crash_core.c assumes kexec_load() and
kexec_file_load() serialize on crash_hotplug_lock() before acquiring
kexec_lock.  However, __crash_hotplug_lock is static to kernel/crash_core.c
and neither do_kexec_load() nor kexec_file_load() acquires it:

CPU0                                CPU1
kexec_file_load()
  kexec_trylock()
  kimage_file_alloc_init()
    ...
    update_cpus_node()
                                    pseries_add_processor()
                                      crash_update_fdt()
                                        crash_hotplug_lock()
                                        kexec_trylock()  <-- fails
  kexec_calculate_store_digests()
  kexec_crash_image =3D image

When kexec_trylock() fails, crash_update_fdt() logs an error and drops the
update, leaving the newly added CPU core absent from the crash FDT (or a
removed core stale) so kdump can fail if a crash later occurs on that CPU.

crash_update_fdt() also omits the kexec_in_progress check used by
crash_handle_hotplug_event(), logging a spurious error during an
in-progress kexec reboot or crash dump.

[ ... ]

> @@ -320,7 +327,9 @@ static void pseries_remove_processor(struct device_no=
de *np)
>  			printk(KERN_WARNING "Could not find cpu to remove "
>  			       "with physical id 0x%x\n", thread);
>  	}
> +
>  	cpu_maps_update_done();
> +	crash_update_fdt(&arg);
>  }

[Severity: Medium]
Should crash_update_fdt() run before cpu_maps_update_done() here, matching
pseries_add_processor()?

pseries_smp_notifier() runs under the of_reconfig_chain read lock after
of_mutex is dropped, and ofdt_write() in /proc/powerpc/ofdt does not hold
device_hotplug_lock.  Dropping cpu_add_remove_lock before calling
crash_update_fdt() allows a concurrent CPU re-add to race with removal:

CPU0                                CPU1
pseries_remove_processor(np1)
  set_cpu_present(cpu, false)
  cpu_maps_update_done()
                                    ofdt_write() ("add_node")
                                      pseries_add_processor(np2)
                                        cpu_maps_update_begin()
                                        set_cpu_present(cpu, true)
                                        crash_update_fdt(add=3Dtrue)
                                        cpu_maps_update_done()
  crash_update_fdt(add=3Dfalse)
    remove_cpu_node_fdt()  <-- deletes re-added node

Because remove_cpu_node_fdt() matches by node basename, the delayed
removal deletes the re-added CPU node from the crash FDT while its CPUs
remain in cpu_present_mask, risking kdump failure on that CPU.

Moving crash_update_fdt(&arg) before cpu_maps_update_done() matches
pseries_add_processor() and preserves the existing lock order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208062522.5365=
76-7-srikar@linux.ibm.com?part=3D3


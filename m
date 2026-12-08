Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C84606A32D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 06:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wMbWcNL3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEbFoAF0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nG/nXVo3ZOb8AD8RoVU+3wCdPlOqQwIw/lxC9k+2OlI=; b=wMbWcNL35fkjXb
	KlvPkJoCCcvgoUL5ESSZnVZvaFBLjR5uNQsAZ9k8pEwlwWtSzqndVLtvIOc8znuUWxDyxpeDj2DrR
	VDh/6nXDTlN6uUncGF0oGrZ2QVDxGeCH0ZAISewFGqXagGLmB1Vg1cReAxEZ4nt2D96SmiOvdds4h
	8+s91R8hrEAEjPCKoD4hf/sUIcA4i5ksr5HDDRhwUN5PXWo0tytGubw6jNpHESTzZPd0C03Y8Z5Ob
	EE9+XtFg7vtJ5Uutf5Ul2JvlFHp6SAA+eW5+pnbztYptblRyEVWA5vT0NcJb8GZp0Lss4nFil5O2h
	ZXe/Wz6WFr8h3AAcgJGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xap0I-00000008KH0-1j4E;
	Tue, 08 Dec 2026 06:48:46 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xap0G-00000008KGr-2zti
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 06:48:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 26C83418F3;
	Tue,  8 Dec 2026 06:48:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A908E1F0092B;
	Tue,  8 Dec 2026 06:48:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796712524;
	bh=nG/nXVo3ZOb8AD8RoVU+3wCdPlOqQwIw/lxC9k+2OlI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LEbFoAF07zmtminyJOtZ4gz6KHDu19HNpiEkqBYzEDHWrrX729lKFveueU/QJxIjy
	 2DbZ4cAweX1GyW5MTlTH8dgJA5d4I1SeEfsKlIcukGcYBV1FkkoX6fYJUoAwQp0i41
	 hcUCR/g1HErg1DyQoNAcG/Gfybhi5ORt15/i4PQx91m+YaoNhN88CKLoPJEATbqjoI
	 KuAXIyVho952jIPhBuP/gurdzjRUs4UeObf2B9saBRnSubOfX1ooqPKpUrp4BJbpFv
	 D31zUIv+HQ9bFkOiPLjtjmnPGckwmhFpfnCSW9womwM6w4ANTRoJ0M6phI2wGdyx4x
	 RpoSXnFSmdomA==
Message-ID: <sashiko-outbox-255885@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] powerpc/kexec: Implement arch_crash_update_fdt()
 with per-CPU FDT helpers
To: "Srikar Dronamraju" <srikar@linux.ibm.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Nicholas Piggin" <npiggin@gmail.com>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>
Cc: "Sourabh Jain" <sourabhjain@linux.ibm.com>, "Dave Young" <ruirui.yang@linux.dev>, "Hari
 Bathini" <hbathini@linux.ibm.com>, kexec@lists.infradead.org
In-Reply-To: <20261208062522.536576-9-srikar@linux.ibm.com>
References: <20261208062522.536576-7-srikar@linux.ibm.com>
 <20261208062522.536576-9-srikar@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 06:48:43 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] powerpc/kexec: missing memsz and fdt_totalsize() checks in
  get_fdt_index()
- [Medium] powerpc/kexec: arch_crash_update_fdt() omits
  kexec_crash_image invalidation
- [Low] powerpc/kexec: remove_cpu_node_fdt() masks non-NOTFOUND FDT
  errors
--

commit 51bd28a8387b32350d0f0e396e157d27c11a3e8f
Author: Srikar Dronamraju <srikar@linux.ibm.com>

powerpc/kexec: Implement arch_crash_update_fdt() with per-CPU FDT helpers

This commit adds add_cpu_node_fdt(), remove_cpu_node_fdt(),
get_fdt_index(), and arch_crash_update_fdt() to update a single CPU node
in the loaded crash kernel's FDT during DLPAR CPU add and remove events.

> diff --git a/arch/powerpc/kexec/core_64.c b/arch/powerpc/kexec/core_64.c
> index 58c13a59b93b5..f3e5beccb1ee9 100644
> --- a/arch/powerpc/kexec/core_64.c
> +++ b/arch/powerpc/kexec/core_64.c
> @@ -559,3 +559,125 @@ int update_cpus_node(void *fdt)
>  	return ret;
>  }
>  #endif /* CONFIG_KEXEC_FILE || CONFIG_CRASH_DUMP */

[ ... ]

> +static int remove_cpu_node_fdt(struct device_node *dn, void *fdt)
> +{
> +	const char *name =3D kbasename(dn->full_name);
> +	int cpus_offset, node_offset, ret;
> +
> +	cpus_offset =3D fdt_path_offset(fdt, "/cpus");
> +	if (cpus_offset < 0) {
> +		pr_err("Error reading /cpus node: %s\n", fdt_strerror(cpus_offset));
> +		return cpus_offset;
> +	}
> +
> +	node_offset =3D fdt_subnode_offset(fdt, cpus_offset, name);
> +	if (node_offset < 0)
> +		return 0;

[Severity: Low]
Should this check specifically for -FDT_ERR_NOTFOUND instead of any
negative error?

fdt_subnode_offset() returns other negative error codes such as
-FDT_ERR_BADSTRUCTURE or -FDT_ERR_TRUNCATED when the /cpus subtree is
malformed, so treating all negative values as an absent node silently
hides FDT corruption without logging.  update_cpus_node() in the same
file explicitly distinguishes -FDT_ERR_NOTFOUND from other errors.

[ ... ]

> +static int get_fdt_index(struct kimage *image)
> +{
> +	void *fdt;
> +	int i;
> +
> +	for (i =3D 0; i < image->nr_segments; i++) {
> +		fdt =3D __va((void *)image->segment[i].mem);
> +		if (fdt_check_header(fdt) =3D=3D 0)
> +			return i;
> +	}
> +
> +	return -1;
> +}

[Severity: Medium]
Can get_fdt_index() read or let libfdt write past the end of
image->segment[i]?

Because crash_update_fdt() accepts userspace kexec_load crash images with
image->hotplug_support set, and sanity_check_segment_list() allows
zero-sized segments, calling fdt_check_header() without checking
image->segment[i].memsz >=3D sizeof(struct fdt_header) can read past the
segment boundary.

In addition, fdt_check_header() only bounds fdt_totalsize(fdt) against
INT_MAX, not against segment.memsz.  Since libfdt relies on
fdt_totalsize(fdt) to bound in-place memmove() writes in fdt_splice_(), an
FDT header claiming a size larger than image->segment[i].memsz lets
add_cpu_node_fdt() or remove_cpu_node_fdt() overwrite adjacent crashkernel
segments or kernel memory.

Checking image->segment[i].memsz >=3D sizeof(struct fdt_header) before
fdt_check_header() and fdt_totalsize(fdt) <=3D image->segment[i].memsz
before returning the index would bound both accesses.

[ ... ]

> +void arch_crash_update_fdt(struct kimage *image, void *arg)
> +{
> +	struct ppc_crash_fdt_arg *fdt_arg =3D arg;
> +	int fdt_index;
> +	void *fdt;
> +
> +	if (!fdt_arg || !fdt_arg->dn)
> +		return;
> +
> +	fdt_index =3D get_fdt_index(image);
> +	if (fdt_index < 0) {
> +		pr_err("Unable to locate FDT segment in crash image\n");
> +		return;
> +	}
> +
> +	fdt =3D __va((void *)image->segment[fdt_index].mem);
> +
> +	if (fdt_arg->add)
> +		add_cpu_node_fdt(fdt_arg->dn, fdt);
> +	else
> +		remove_cpu_node_fdt(fdt_arg->dn, fdt);
> +}

[Severity: Medium]
Should arch_crash_update_fdt() temporarily invalidate kexec_crash_image
with xchg(&kexec_crash_image, NULL) / xchg(&kexec_crash_image, image)
around the in-place FDT update, as update_crash_fdt() and
update_crash_elfcorehdr() in arch/powerpc/kexec/crash.c do?

Although crash_update_fdt() holds __kexec_lock, lockless readers on the
panic path inspect kexec_crash_image directly.  With
crash_kexec_post_notifiers enabled, a concurrent panic on another CPU
reaches crash_smp_send_stop() before __crash_kexec():

CPU0                          CPU1
crash_update_fdt()
  kexec_trylock()
  arch_crash_update_fdt()
    add_cpu_node_fdt()        vpanic() [crash_kexec_post_notifiers]
                                crash_smp_send_stop()
                                  if (kexec_crash_image)  <-- non-NULL
                                    crash_kexec_prepare()
                                      printk_deferred_enter()
                                      crashing_cpu =3D ...
  <NMI IPI>                           crash_kexec_prepare_cpus()
  crash_ipi_callback()
    while (!time_to_dump)
                                __crash_kexec(NULL)
                                  kexec_trylock()  <-- fails

Because CPU0 is parked in crash_ipi_callback() while still holding
__kexec_lock, __crash_kexec() cannot launch kdump and time_to_dump is
never set.  The panicking system is left in a half-kdump state with
kdump_in_progress() true and deferred printk never exited, suppressing
legacy console flushes.  Separately, pvpanic_panic_notify() reads
kexec_crash_loaded() locklessly and reports PVPANIC_CRASH_LOADED to the
hypervisor even though kdump will not run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208062522.5365=
76-7-srikar@linux.ibm.com?part=3D2


Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67536606A325
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 12:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hH766nwg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRqUMH1f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RdtLddx49Eqki7v5to9dVDudOrOx/TJUluWthLoYFcU=; b=hH766nwgxfkOGs
	Ie0CcJs5sZ1SI7PHvUhS+Op7gmGEpM90mfdTeCCt7Fzuy/2jQesjsgYn4jFgmw29IFPHlSfnbKpOO
	C0J3RbMXdyz9P5NRxv0L5kS1LHEckq70EtH8AE2XkMWvY7kiAcaubT05X1rY0zHFKPLyHo0w20o7R
	5d8t1DwySjlmKB/QH9ajLzoB62puqna8fQvjGQJDhcYsdd505MGf+UpEdq/k/MB9+AMN+qFqQtN7j
	NW2h6cEGimxcGe6NlLqtQlWZuIXB01JuEntqUG0A9JPE1wDf1PXY8sLP6Gptnxe+d6m0kYYLk//v3
	CIr8CjxgPGlEzWBBI9Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzeT-00000000fSQ-2AcN;
	Fri, 11 Dec 2026 12:23:05 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzeQ-00000000fRz-4Ait
	for kexec@lists.infradead.org;
	Fri, 11 Dec 2026 12:23:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 58356620D2;
	Fri, 11 Dec 2026 12:23:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 133F91F0093B;
	Fri, 11 Dec 2026 12:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991782;
	bh=RdtLddx49Eqki7v5to9dVDudOrOx/TJUluWthLoYFcU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iRqUMH1f+ufagg3pM8r/gyGrPNSyeQ1JlMZVBfJQlMxLwvRrLvEMnvSVa0pc7Dyzl
	 +XLKEfGEtvt1sNHw+x3diKt/yA6pw8+5joqh4tn2VKSmZEdzzn6EfX8X4axR0HiHIc
	 JMy6ErhU48GlzT1uHwSiESqonmvxBxFusIFL2Inuhaqil6i+65arbx0XsoNOXSi+B9
	 BWx4o5Ums/xkqQxmSuI1Wt1F8PVbXa8/XhZb0QR7+Scs+3VysKqYSbxyBqi4p7rH1D
	 q7N0PS9RKrsmjxzf4FKa0GiEmojyEvYQwgX/aPVVNcQDV46c9b4NuMB1S/UnyT7uXS
	 sqKdVR/dg4BzQ==
Message-ID: <sashiko-outbox-263374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] kho: allow disabling KHO at runtime
To: "Avi Kivity" <avi@lists.scylladb.com>, linux-mm@kvack.org, kexec@lists.infradead.org, "Alexander
 Graf" <graf@amazon.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Pasha Tatashin" <tatashin@kernel.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Oscar Salvador" <osalvador@suse.de>, linux-cxl@vger.kernel.org, "Avi
 Kivity" <avi@scylladb.com>
In-Reply-To: <20261210-kho-runtime-disable-v4-2-1cd6fb99a347@scylladb.com>
References: <20261210-kho-runtime-disable-v4-0-1cd6fb99a347@scylladb.com>
 <20261210-kho-runtime-disable-v4-2-1cd6fb99a347@scylladb.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 12:23:00 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] kho: incoming bootmem trapped as CMA and handles leaked when
  KHO disabled
- [Medium] kho: unaddressed core-mm maintainer objection to
  cma_pageblocks helpers
- [Medium] kho: unaddressed maintainer objection to runtime-disable ABI
  and mm hooks
- [Low] kho: cma_pageblocks handles leaked when kho_alloc_bootmem_cpb()
  fails
- [Low] kho: kho_bootmem_cpb pointer array leaked by kho_disable()
- [Low] kho: kho_disable() mixes guard(mutex) cleanup with goto
  unwinding
- [Low] kho: unmarked totalcma_pages and zone->cma_pages reads race with
  kho_disable()
--

commit 2cb024933c0bd30ee6c5210bd7cb4400b2e8d265
Author: Avi Kivity <avi@scylladb.com>

kho: allow disabling KHO at runtime

This commit adds /sys/kernel/kho/enabled to disable KHO at runtime and
release its MIGRATE_CMA bootmem areas back to general use via the
cma_pageblocks helpers.

> diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/A=
BI/testing/sysfs-kernel-kho
> new file mode 100644
> index 0000000000000..3342b6e2ee126
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-kernel-kho
> @@ -0,0 +1,12 @@
> +What:		/sys/kernel/kho/enabled
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	linux-mm@kvack.org
> +Description:
> +		Reads 1 if Kexec HandOver (KHO) is enabled, 0 otherwise.
> +
> +		Writing 0 disables KHO and returns its bootmem areas, which
> +		are otherwise restricted to movable allocations, to general
> +		use. This fails with -EBUSY while a kexec image is loaded or
> +		live update is enabled. Once disabled, KHO cannot be enabled
> +		again until the next boot; writing 1 then fails with -EINVAL.

[Severity: Medium]
As reported by Mike Rapoport on v3 [1], this still introduces the
/sys/kernel/kho/enabled runtime-disable ABI and relies on KHO-only core-mm
cma_pageblocks helpers, despite the KHO maintainer's objection in favor of
using the existing kho=3Doff boot parameter.  Has that objection been
resolved?

[ ... ]

> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 15fb892a4412d..b6346359799d3 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c

[ ... ]

> @@ -1860,38 +1864,32 @@ static int __init kho_kexec_metadata_init(const v=
oid *fdt)

[ ... ]

> +static void __init kho_claim_incoming_bootmem(void)
>  {
> +	kho_alloc_bootmem_cpb();
> =20
> +	for (int i =3D 0; i < kho_bootmem_cnt; i++) {
> +		/*
> +		 * A KHO boot can reserve CMA areas inside bootmem; those are
> +		 * left to mm/cma.c.
> +		 */
> +		struct cma_pageblocks *cpb =3D
> +			cma_pageblocks_claim(PHYS_PFN(kho_bootmem[i].addr),
> +					     PHYS_PFN(kho_bootmem[i].size));

[Severity: Medium]
As reported by David Hildenbrand (Arm) on v3 [2], this still depends on
core-mm changes added solely for KHO runtime disablement -- the
cma_pageblocks helpers in commit "mm/page_alloc: add cma_pageblocks
handles" and the concurrent zone->cma_pages handling in
mm/memory_hotplug.c.  Has core-mm maintainer agreement been reached on
adding these hooks?

> +		if (kho_bootmem_cpb)
> +			kho_bootmem_cpb[i] =3D cpb;
>  	}
>  }

[Severity: Low]
Does this leak the struct cma_pageblocks handle returned by
cma_pageblocks_claim() when kho_alloc_bootmem_cpb() fails?  The same
happens for cma_pageblocks_init_reserved() in the cold-boot loop of
kho_init().  Adding an else kfree(cpb) branch would avoid leaking those
allocations.

> @@ -1902,7 +1900,7 @@ static __init int kho_init(void)
>  	int err =3D 0;
> =20
>  	if (is_kho_boot())
> -		kho_account_incoming_bootmem();
> +		kho_claim_incoming_bootmem();
> =20
>  	if (!kho_enable)
>  		return 0;

[Severity: Medium]
On a KHO boot with kho=3Doff, kho_init() calls kho_claim_incoming_bootmem()
and then returns early because kho_enable is false.  Does this leave all
incoming bootmem areas permanently trapped as MIGRATE_CMA and counted in
zone->cma_pages and totalcma_pages, while leaking kho_bootmem_cpb and the
claimed cma_pageblocks handles?

Because kho_enable is already false, writing 0 to /sys/kernel/kho/enabled
returns immediately from kho_disable() without releasing those areas or
clearing kho_bootmem_cnt.  The same leak happens if kho_init() jumps to
err_free_bootmem on a KHO boot.

[ ... ]

> @@ -2205,3 +2202,138 @@ int kho_locate_mem_hole(struct kexec_buf *kbuf,

[ ... ]

> +static int kho_disable(void)
> +{
> +	unsigned long released =3D 0;
> +	unsigned int i, cnt;
> +	int err =3D 0;
> +
> +	/*
> +	 * Held across the release of the bootmem areas, so that a concurrent
> +	 * disable or a read of the enabled attribute only completes once the
> +	 * bootmem areas are fully released.
> +	 */
> +	guard(mutex)(&kho_disable_lock);
> +
> +	if (!kho_enable)
> +		return 0;
> +
> +	/*
> +	 * Holding the kexec lock serializes against kexec_file_load(), which
> +	 * places segments into bootmem and skips checksum verification based
> +	 * on kho_is_enabled().
> +	 */
> +	if (!kexec_trylock())
> +		return -EBUSY;
> +
> +	/*
> +	 * A loaded image may have segments in bootmem and no checksums, and
> +	 * live update relies on KHO to carry its state over.
> +	 */
> +	if (kexec_image || liveupdate_enabled()) {
> +		err =3D -EBUSY;
> +		goto out_unlock;
> +	}

[ ... ]

> +	for (i =3D 0; kho_bootmem_cpb && i < cnt; i++) {
> +		released +=3D cma_pageblocks_release(kho_bootmem_cpb[i]);

[Severity: Low]
Can concurrent reads of /proc/meminfo, /proc/zoneinfo, or __show_mem()
trigger KCSAN data races here?  cma_pageblocks_release() now updates
zone->cma_pages and totalcma_pages at runtime with WRITE_ONCE(), while
zone_cma_pages() (called locklessly from zoneinfo_show_print()),
meminfo_proc_show(), and __show_mem() still perform plain unmarked loads
of those counters.

> +		kho_bootmem_cpb[i] =3D NULL;
> +	}

[Severity: Low]
Does kho_disable() leak the kho_bootmem_cpb array itself?  Each element is
released and cleared, but kho_bootmem_cpb is never passed to kfree() and
set to NULL even though KHO cannot be re-enabled afterwards.

> +
> +	pr_info("disabled, released %lu pages from %u bootmem areas\n",
> +		released, cnt);
> +	return 0;
> +
> +out_unlock:
> +	kexec_unlock();
> +	return err;
> +}

[Severity: Low]
This isn't a bug, but kho_disable() mixes guard(mutex)(&kho_disable_lock)
with goto-based error unwinding.  Since out_unlock has only one caller,
calling kexec_unlock() and returning -EBUSY inline avoids the goto and
drops the err variable.

[1] https://lore.kernel.org/r/axqYlGgYaYvfDaqc@kernel.org
[2] https://lore.kernel.org/r/157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.o=
rg

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-kho-runtim=
e-disable-v4-0-1cd6fb99a347@scylladb.com?part=3D2


Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5069606A32D
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 00:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cp1Gr9XS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdcASKXf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uxarG5S1yuAFRT3Ftna1/DvMRgA6+8J2AubwQumUCx4=; b=cp1Gr9XSx0CoMt/ha5WSn/WkPF
	Tmp59+H6tdV0wXTxgrRT0cZe7l6a9EOrfx70aprOG84kySE3N+m2rmGPUn6/dJnExASt08svAKEqE
	rtZrWpuFI/sNbnvRrNiSbPPQ6WlBx0Hnz5IBglAepHo4fy2BBqQl1kOC2bz576YPAoTidL3aHr21B
	WJnRUTkxQ8l1JDsEbKgyrt2ih02qPu55TxVfxZL487HL/mP5MGa6VbuxX9iwKGFHFPcs5QfTatOJa
	cpyh58xUqrr8uybgXnJHQmiY6RdRW0IQ6FkY/pALJNwxj2aaT2+oaStFzdE3TJ2sqYs8zAzx83HHH
	ARIzUnDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYug6-0000000D5I8-2gKW;
	Thu, 03 Dec 2026 00:28:02 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYug5-0000000D5Hb-1ixu
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 00:28:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CE2CA402C2;
	Thu,  3 Dec 2026 00:28:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E1631F000C1;
	Thu,  3 Dec 2026 00:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796257680;
	bh=uxarG5S1yuAFRT3Ftna1/DvMRgA6+8J2AubwQumUCx4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cdcASKXf3jwf/0zSlZwXRn/0Jf+kvVJHjkxDTQaSCPeKA6T6LBWAiACiyOxLmfgnp
	 k4Du4jYe9YfG5EdHWExgER3q+5SGla1KpLavwjrHSXkDL0oo+AeFKH81aUwIiF3005
	 Q4bFg4uRg4/ayedjaeL/XaVmHkhi351i5g4ej7bQ1NQGvkbPuUiPXm6zgPH/xsbg9K
	 WOAXvMzmwV1WkDao0vY/lJvKFFDGuFQ/hYQDWg+2rDbFXkcFBTW/eTCj3ToxecGuqy
	 LYXDuM3PR5DeLdaatQp5uuJziiTEoU/VQoIrhE1OMEfczM7nqyvmlJa4BCBJO6ULAv
	 mU7dgCW8wb/WQ==
Message-ID: <sashiko-outbox-246848@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 11/11] mm/extmem: preserve carved regions across KHO
 kexec
To: "Suseendran Bhaskaran" <suseendranb@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Dan Williams" <djbw@kernel.org>, "David
 Hildenbrand" <david@kernel.org>
Cc: "Alexander Graf" <graf@amazon.com>, "Alison Schofield" <alison.schofield@intel.com>, "Andy
 Lutomirski" <luto@kernel.org>, "Borislav Petkov" <bp@alien8.de>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Changyuan Lyu" <changyuanl@google.com>, "Dave
 Hansen" <dave.hansen@linux.intel.com>, "Dave Jiang" <dave.jiang@intel.com>, "David
 Rientjes" <rientjes@google.com>, "Frank van der Linden" <fvdl@google.com>, "H.
 Peter Anvin" <hpa@zytor.com>, "Ingo Molnar" <mingo@redhat.com>, "Ira Weiny" <iweiny@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Michal Hocko" <mhocko@suse.com>, "Oscar
 Salvador" <osalvador@suse.de>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Shuah Khan" <skhan@linuxfoundation.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Vishal Verma" <vishal.l.verma@intel.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Will Deacon" <will@kernel.org>, kexec@lists.infradead.org, linux-cxl@vger.kernel.org, linux-mm@kvack.org, nvdimm@lists.linux.dev, x86@kernel.org
In-Reply-To: <20261202001946.1226273-12-suseendranb@google.com>
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-12-suseendranb@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 00:27:59 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/extmem: use-after-free in debugfs after kho_restore_free()
- [Low] mm/extmem: preserved folio leak on header error in
  extmem_kho_revive()
--

commit 9f04f9db25ca8f17e991389629e8f29959226fb9
Author: Suseendran Bhaskaran <suseendranb@google.com>

mm/extmem: preserve carved regions across KHO kexec

This commit preserves boot-carved extmem physical memory regions and their
alignments across a Kexec HandOver (KHO) kexec using an "extmem" KHO
subtree descriptor table.

> diff --git a/mm/extmem_kho.c b/mm/extmem_kho.c
> new file mode 100644
> index 0000000000000..53d83fd8b84c5
> --- /dev/null
> +++ b/mm/extmem_kho.c
> @@ -0,0 +1,188 @@
[ ... ]
> +int __init extmem_kho_revive(void)
> +{
> +	const struct kho_extmem_ser *ser;
> +	phys_addr_t ser_phys;
> +	size_t blob_size;
> +	unsigned int i;
> +	int err;
> +
> +	err =3D kho_retrieve_subtree(EXTMEM_KHO_ENTRY_NAME, &ser_phys,
> +				   &blob_size);
> +	if (err =3D=3D -ENOENT)
> +		return -ENOENT;
> +	if (err) {
> +		pr_warn_once("failed to retrieve KHO subtree: %pe\n",
> +			     ERR_PTR(err));
> +		return err;
> +	}
> +
> +	if (!ser_phys || !PAGE_ALIGNED(ser_phys) || blob_size < sizeof(*ser) ||
> +	    blob_size > struct_size(ser, regions, EXTMEM_MAX_REGIONS) ||
> +	    !extmem_kho_is_ram(ser_phys, PAGE_SIZE)) {
> +		err =3D -EINVAL;
> +		goto err_warn;
> +	}
> +
> +	ser =3D phys_to_virt(ser_phys);
> +	if (ser->version !=3D KHO_EXTMEM_VERSION || !ser->nr_regions ||
> +	    blob_size !=3D struct_size(ser, regions, ser->nr_regions)) {
> +		err =3D -EINVAL;
> +		goto err_warn;
> +	}
> +
> +	extmem_kho_in_ser_phys =3D ser_phys;

[Severity: Low]
Does this leak the preserved folio at ser_phys if the header validation
fails (for example, on a KHO_EXTMEM_VERSION mismatch)?  Jumping to
err_warn before setting extmem_kho_in_ser_phys leaves it zero, so
extmem_kho_init() never reclaims the folio that kho_mem_retrieve()
reserves.

[ ... ]

> +static int __init extmem_kho_init(void)
> +{
> +	struct kho_extmem_ser *ser;
> +	unsigned int i;
> +	size_t size;
> +	int err;
> +
> +	if (extmem_kho_in_ser_phys && is_kho_boot())
> +		kho_restore_free(phys_to_virt(extmem_kho_in_ser_phys));

[Severity: Medium]
Does freeing extmem_kho_in_ser_phys here cause a use-after-free when
/sys/kernel/debug/kho/in/sub_fdts/extmem is read?

kho_init() runs earlier at fs_initcall and registers a debugfs blob for
every incoming KHO subnode pointing directly to phys_to_virt(*blob_phys):

kernel/liveupdate/kexec_handover_debugfs.c:kho_in_debugfs_init() {
    ...
		blob =3D phys_to_virt(*blob_phys);
		err =3D __kho_debugfs_blob_add(&dbg->fdt_list, sub_fdt_dir, name,
					     blob, *blob_size);
    ...
}

When extmem_kho_init() runs at late_initcall and calls kho_restore_free(),
the folio is returned to the page allocator while the debugfs entry keeps
the dangling pointer for the lifetime of the kernel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202001946.1226=
273-1-suseendranb@google.com?part=3D11


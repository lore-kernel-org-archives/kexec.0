Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDCF606A31D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 02:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4/p+HTxm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLV0CaNo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VaH9KfD/h95izB7XSgxvpEs7uyRgzWj8JK8+wOOwc1Y=; b=4/p+HTxmzGV648
	I9J4yWYu8ThPq6PDRFXDAHgF6z3RS2SGwdPXTKjxa6dpDZZ4xCQrxFfyuYuLirC5/Sr8TTOjvJSxK
	D4Z7gc5MFe2I+8FkUsEOsYrOVqnh1OtYMQmCDUxjSz8EgLIKnSMMYWnuTW1ObYrvOaKZSsvLbCxl1
	tN2t7jdA34Uyd0K7cdeB3fmzT3Ufh5MuNRPqF1RRJcX46TddbIesBNojMqCGMHtCOihKlHWukPpw+
	vzDnHOuNlra7fAoy9HdyXbaYuT+ucYq3lHTWBtkC/MtYaGN6CEVEFSwdv0BBCZemPJnF2aqmLokEC
	w7yOlStTV4orleGQf0ZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7n0-0000000AlE5-1Fip;
	Wed, 09 Dec 2026 02:52:18 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7mx-0000000AlCe-1odp
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 02:52:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D2C22618ED;
	Wed,  9 Dec 2026 02:52:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87D3E1F00A13;
	Wed,  9 Dec 2026 02:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784734;
	bh=VaH9KfD/h95izB7XSgxvpEs7uyRgzWj8JK8+wOOwc1Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MLV0CaNojHkB3pqsOpN7tLJCwJr0q5nlhNRvujmUqAgMQYhmmTf/AlitJxNLYZY+T
	 yhkM1NmZBsxiVsPliqkEGdQCj+DSjON6s8K6QGMm+VqlIaXo2OduQ15cQsgwTDbrAE
	 i4EFwpq1aLodtlmBHEktC69FGpE/E4xXkCxwPb4XaKcBRBoqlpMi2siU9uap9kJV8e
	 GV9tfoJqxysTsKFtVEqQnWOhwpv5X2njKLmLW2pAR1EK+na1YVRZ4c3n7lxsfuTxKQ
	 6mPKUGHMbxnaBiH01ZHK/PVfPnzx2monzoCM7LEv2fMuQFD9LdQJ20JJCH0Bo+PyC9
	 vE/+TgDRCHYJA==
Message-ID: <sashiko-outbox-257917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 4/8] crash_core: replace for_each_mem_range() with
 for_each_mem_region()
To: "Wandun Chen" <chenwandun1@gmail.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev, rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com, pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com, ruanjinjie@huawei.com, devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org, conor+dt@kernel.org
In-Reply-To: <20261208024932.2843062-5-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-5-chenwandun1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:52:10 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crash_core: for_each_mem_region() races with memremap_pages()
  on arm64
--

commit 77135aa827e198c9d8b990d5e2a0243d1477756a
Author: Wandun Chen <chenwandun@lixiang.com>

crash_core: replace for_each_mem_range() with for_each_mem_region()

This commit replaces for_each_mem_range() with for_each_mem_region() in
the weak arch_get_system_nr_ranges() and arch_crash_populate_cmem()
defaults and filters MEMBLOCK_NOMAP regions explicitly through a new
crash_should_skip_region() helper.

> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
> index 43c0bb0ddc8f9..394a0bbcd01e8 100644
> --- a/kernel/crash_core.c
> +++ b/kernel/crash_core.c
> @@ -283,25 +283,34 @@ static struct crash_mem *alloc_cmem(unsigned int nr=
_ranges)
>  }
> =20
>  #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
> +/* Exclude NOMAP regions from the vmcore. */
> +static bool crash_should_skip_region(struct memblock_region *reg)
> +{
> +	return memblock_is_nomap(reg);
> +}
> +
>  unsigned int __weak arch_get_system_nr_ranges(void)
>  {
>  	unsigned int nr_ranges =3D 2 + crashk_cma_cnt; /* crashk_res + crashk_l=
ow_res, +CMA splits */
> -	phys_addr_t start, end;
> -	u64 i;
> +	struct memblock_region *reg;
> =20
> -	for_each_mem_range(i, &start, &end)
> +	for_each_mem_region(reg) {
> +		if (crash_should_skip_region(reg))
> +			continue;
>  		nr_ranges++;
> +	}
>  	return nr_ranges;
>  }
> =20
>  int __weak arch_crash_populate_cmem(struct crash_mem *cmem)
>  {
> -	phys_addr_t start, end;
> -	u64 i;
> +	struct memblock_region *reg;
> =20
> -	for_each_mem_range(i, &start, &end) {
> -		cmem->ranges[cmem->nr_ranges].start =3D start;
> -		cmem->ranges[cmem->nr_ranges].end =3D end - 1;
> +	for_each_mem_region(reg) {
> +		if (crash_should_skip_region(reg))
> +			continue;
> +		cmem->ranges[cmem->nr_ranges].start =3D reg->base;
> +		cmem->ranges[cmem->nr_ranges].end =3D reg->base + reg->size - 1;
>  		cmem->nr_ranges++;
>  	}
>  	return 0;

[Severity: Medium]
Can for_each_mem_region() race with memblock_double_array() here and
dereference a freed memblock.memory.regions array or overflow
cmem->ranges[]?

crash_prepare_headers() holds device_hotplug_lock, not mem_hotplug_lock.
On arm64, pagemap_range() takes only mem_hotplug_begin() and calls
arch_add_memory() -> memblock_clear_nomap() -> memblock_isolate_range(),
which resizes memblock.memory.regions whenever cnt + 2 > max.

CPU0                                CPU1
crash_prepare_headers()
  lock_device_hotplug()
  arch_crash_populate_cmem()
    reg =3D memblock.memory.regions
                                    pagemap_range()
                                      mem_hotplug_begin()
                                      arch_add_memory()
                                        memblock_clear_nomap()
                                          memblock_double_array()
                                            memblock.memory.regions =3D new
                                            kfree(old)
    reg < memblock.memory.regions + cnt  <-- cross-allocation compare
    reg->base                            <-- use-after-free

Unlike index-based for_each_mem_range(), for_each_mem_region() holds a
raw pointer reg into the old array and checks it against the live
memblock.memory.regions + memblock.memory.cnt each iteration.  Writes
through cmem stop the compiler from hoisting memblock.memory.regions.

After the swap, comparing reg against the new allocation either marches
past the old array and overflows cmem->ranges[], or stops early and
truncates the vmcore map.  When the old array was dynamically allocated,
dereferencing reg is also a use-after-free.

Acquiring get_online_mems()/put_online_mems() inside
crash_prepare_headers() (nested inside lock_device_hotplug()) would
serialize against pagemap_range().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024932.2843=
062-1-chenwandun1@gmail.com?part=3D4


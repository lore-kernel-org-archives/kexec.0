Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E08606A31F
	for <kexec@archiver.kernel.org>; Mon, 28 Dec 2026 09:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2lyMRIrK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtRs1gSw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pVq8f1/namirdc32pQyEuDiNLcJmrQ/HpWJ+ilA06+M=; b=2lyMRIrKOgA5pCNr54aQ3hfQsw
	gUkXGdu7wwQo7egElu/Pbu0SuHia2wH/cQMTfj8nj1hhvD5R7pYUPj9mL1uankkP2JNUVm3nLDjts
	4dkMYEtV71BgRR5TrnFwfPbOtKK2tIwNd7w5gqX+um0tOszJLEOPEN4HiBuOVFZ+aDB4GFmHQh64T
	lrZ2KdwDpmq4G7s8tq13KSp6uuF5nQeahe95KPi9HJTRWubf3eEKgTMh7pP3sB1HI8ntRyl+mB434
	d5G24GkAWR/A6VImkFWsnTxsL+QHsMDyjY7HtNdaBhNKMX4zIGiTaLvRGhcCvh+SQDFtrGpffrqsI
	uODlr6FQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6nN-00000001qWC-3BVm;
	Mon, 28 Dec 2026 09:13:33 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi6nM-00000001qW6-04dm
	for kexec@lists.infradead.org;
	Mon, 28 Dec 2026 09:13:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 78F30434A8;
	Mon, 28 Dec 2026 09:13:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89BC01F000D9;
	Mon, 28 Dec 2026 09:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798449211;
	bh=pVq8f1/namirdc32pQyEuDiNLcJmrQ/HpWJ+ilA06+M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jtRs1gSwqHFehlkRu7z5IwQtEVp54D6+kannBn4Z0RTHcMpnPsSKKKXXhHHOi7RO3
	 eSC6pv5wOY6stSqNMq6pU2tMQXCXF1jyp9Jk49AsszDYXO3hicLWKIkYFZWWEDRwQX
	 4dmgiUq+/vu+BQFUo8oeVC82y0jryecxn3R+LL6TB7x60icEhLK3B1NFC2WSzmMHY4
	 zyJWurV0LJ3zig/XoYkOLwR/hyneBOthM4gKQ7P4YYY/gJ9Qsr2maUew2PU/OCXd8E
	 mF9VYRYPhCLFL4wKV2iOAGkyCKxsAB6y8St2fDZjI4h1X9kYIKFOjl1iqd+3TbHSk3
	 VGfiMiLsoaLcA==
Date: Mon, 28 Dec 2026 11:13:25 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org,
	robh@kernel.org, saravanak@kernel.org, devicetree@vger.kernel.org,
	graf@amazon.com, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: Re: [PATCH v1 3/3] of: kexec: remove stale kho properties even
 without kho support
Message-ID: <azIoNZnFL0y9UY8b@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
 <20261224222938.811248-4-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224222938.811248-4-tatashin@kernel.org>
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 05:29:38PM -0500, Pasha Tatashin wrote:
> A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
> properties in /chosen and can reuse the memory they describe. On the
> next kexec it copies its boot FDT, but the code that removes those
> properties is compiled out. A third kernel with kho enabled can then
> try to revive state at addresses that no longer belong to the handover.
> 
> Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
> new properties only when the current kernel supplies a handover.
> 
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  drivers/of/kexec.c | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
> index bb4e0d9bfd38..2c5e1edc1ed1 100644
> --- a/drivers/of/kexec.c
> +++ b/drivers/of/kexec.c
> @@ -258,7 +258,6 @@ static inline int setup_ima_buffer(const struct kimage *image, void *fdt,
>  static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node)
>  {
>  	int ret = 0;
> -#ifdef CONFIG_KEXEC_HANDOVER
>  	phys_addr_t fdt_mem = 0;
>  	phys_addr_t fdt_len = 0;
>  	phys_addr_t bootmem_arr = 0;
> @@ -271,7 +270,7 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
>  	if (ret && ret != -FDT_ERR_NOTFOUND)
>  		return ret;
>  
> -	if (!image->kho.fdt || !image->kho.bootmem)
> +	if (!IS_ENABLED(CONFIG_KEXEC_HANDOVER) || !image->kho.fdt || !image->kho.bootmem)

Can the new case go as a separate if? Would be a tad more readable.

>  		return 0;
>  
>  	fdt_mem = image->kho.fdt;
> @@ -288,7 +287,6 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
>  	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-bootmem",
>  				       bootmem_arr, bootmem_len);
>  
> -#endif /* CONFIG_KEXEC_HANDOVER */
>  	return ret;
>  }
>  

-- 
Sincerely yours,
Mike.


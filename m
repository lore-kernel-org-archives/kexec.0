Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B336606A325
	for <kexec@archiver.kernel.org>; Mon, 30 Nov 2026 16:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FWL4u7nG;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b3rtoADW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ng7JKT+d7LhusyfuKZG7g7vIxpAUFYCcvWTENnG9jvA=; b=FWL4u7nGZOzlU0u6ExiygMrb9/
	JawtrCJkggqk7fSWI2IYOOk3ndf/z6L7bhjV7CkIiE+gm6VBsrgoTLlprTnqhVWO/xfEJfPmhwoMT
	YKUSfeSlWosZWmsldrXZDiAjn7MBQ4fEdsLBgetbL0uTMsZsuXcoVTeUll1VNelNq4kwtmsf0N3Dn
	as1matxq/f4urSi27jIhR2sES4hpSOFOl+hUlKSQJWRp6RSi1atv6NcCeXbrDhuINQ1iKmJlHJiYg
	j7yXwzutrtdQfYzNredV19RQuhEoOan03jFKSUVhhQ9I7+1dZH+POaZ4dp4JDjKc9p5Ya9/A/yIcX
	FJA+fWPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3wp-00000005DvR-32J5;
	Mon, 30 Nov 2026 16:09:47 +0000
Received: from mail-ej1-x648.google.com ([2a00:1450:4864:20::648])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3wE-00000005DtC-1uVe
	for kexec@lists.infradead.org;
	Mon, 30 Nov 2026 16:09:11 +0000
Received: by mail-ej1-x648.google.com with SMTP id a640c23a62f3a-c505ee61160so996062266b.0
        for <kexec@lists.infradead.org>; Mon, 30 Nov 2026 08:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054948; x=1796659748; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ng7JKT+d7LhusyfuKZG7g7vIxpAUFYCcvWTENnG9jvA=;
        b=b3rtoADWuDzJjWcVVEjjpbhXPpgEa5OCEUNhsJv+dQLazIV5/sdwDISuXALjWaXB8h
         8gA7TJY1UAJAOrQpDWnGR168RL5NFaT8a3V0oq6qIBhtM+Yz5IuzFaeejl8Mys57oedJ
         elo7HYfKleDlmKHAwRELZZWKSjRausitPbNo16uJYWlvmaOyZL25Ksw4g9izll/6Hp9U
         CszZB3lOx8pmX4sJi3C50z8vLDJVhX9NVlWCnoVCotpNbBmIXJgM7HF2CxgeEJrrvzXS
         zIkaRvnFep5A3oLY7CLe51yvUrUtay/Y64Zkmx7pd1u6ed9MsNc6Y+7kXPHfynvRZ9T4
         UFAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054948; x=1796659748;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ng7JKT+d7LhusyfuKZG7g7vIxpAUFYCcvWTENnG9jvA=;
        b=vUBcpvnldLtwbkafR0UdyH75Fgl7wX0iv5ibzOHt+dK8YIgLe/QFWlK+ZDPrkPGulu
         h80LZeoc02Y71OFF1x8y9XRPBa0qnU9j6th8By8NbHB8uHmU8uAqK78bE4faEwTsUgGa
         gtlIgTZK+TYuMjfU60e0gdJvoCWWet0HVDdEpAsLNuujY632Zx8BJOx8dLW2y0PsZjc0
         zU9jhgddwqc8CZ1fy56lD4+DX4BYZSnou0hSO2G3iPO+OBZR15xVzcDCVkBvAk7jHyfr
         rFJ904tBxI/uE+Q/Pmbi83FPS/+Bzoxgn6kK3IXeVn3FJIsnhDbNOv2/ZtXScrpyfsGE
         zF3A==
X-Forwarded-Encrypted: i=1; AL+hErFsNDBNYOkZaHQJpyqhLtokxqEunev8ZBO0ISP1JZuGI9AM7PVU2xiDVjFMA8PcWPbJHM8kgA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+P+mBuPp0fpg1vZPibKULGHGiDnsssDIZPU8PU5v3Rd1VILflJ
	GNFm9hN7kynthl+g7mwI65X42O1KZO1nCMuXoLOhMuB6QBHNLySYRa6z6UkfMy/o73Pt6SnGDkE
	z3mHe+n9u0piESKtlag==
X-Received: from ejzr19.prod.google.com ([2002:a17:906:c293:b0:c3f:8199:7182])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:17c9:b0:c46:7ec3:fde7 with SMTP id a640c23a62f3a-c513a8920damr2165728166b.31.1796054947137;
 Mon, 30 Nov 2026 08:09:07 -0800 (PST)
Date: Mon, 30 Nov 2026 16:09:06 +0000
In-Reply-To: <2vxzh5h3wjv8.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-8-tarunsahu@google.com>
 <2vxzh5h3wjv8.fsf@kernel.org>
Message-ID: <9huzpkvmmhct.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 07/19] kho: vmalloc: Add the feature header
From: tarunsahu@google.com
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, 
	maz@kernel.org, will@kernel.org, David Matlack <dmatlack@google.com>, 
	Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, loganodell@google.com, 
	arnd@arndb.de, dwmw2@infradead.org, baolu.lu@linux.intel.com, 
	Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, alex@shazbot.org, 
	gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, kvm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	skhawaja@google.com, sagis@google.com, linux-arch@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_080910_513405_66D41CE3 
X-CRM114-Status: GOOD (  27.54  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pratyush Yadav <pratyush@kernel.org> writes:

> On Tue, Nov 10 2026, Tarun Sahu wrote:
>
>> Register struct kho_vmalloc with the KHO serialization feature header
>> mechanism to allow future additive fields or feature extensions without
>> breaking live update ABI compatibility.
>>
>> Add DECLARE_KHO_SER(kho_vmalloc, 16, 0, 0) to register the 16-byte
>> structure with 0 required and 0 optional features. Update function
>> prototypes in include/linux/kexec_handover.h to take
>> DECLARE_KHO_SER_HDR(kho_vmalloc, *fhdr) parameters, documenting which
>> registered structure the feature header belongs to while enforcing
>> compile-time type verification.
>>
>> In kho_preserve_vmalloc(), initialize the feature header with
>> kho_ser_init() and access the payload fields via kho_ser_payload().
>> In kho_restore_vmalloc(), validate incoming required features with
>> kho_ser_validate() and access payload fields via kho_ser_payload().
>> In kho_unpreserve_vmalloc(), access payload fields via kho_ser_payload().
>> The chunk page format and traversal remain unchanged.
>>
>> Update memfd_luo and test_kho to pass typed feature header pointers
>> and use kho_ser_size() for allocation sizing.
>>
>> Signed-off-by: Tarun Sahu <tarunsahu@google.com>
> [...]
>> diff --git a/include/linux/kho/abi/memfd.h b/include/linux/kho/abi/memfd.h
>> index 7b49dd6d7e2a..b0597c438973 100644
>> --- a/include/linux/kho/abi/memfd.h
>> +++ b/include/linux/kho/abi/memfd.h
>> @@ -80,9 +80,9 @@ static_assert(!IS_ENABLED(CONFIG_64BIT) ||
>>   * @seals:     The seals present on the memfd. The seals are uABI so it is safe
>>   *             to directly use them in the ABI.
>>   * @flags:     Flags for the file. Unused flag bits must be set to 0.
>> - * @nr_folios: Number of folios in the folios array.
>> - * @folios:    Pointer to KHO vmalloc descriptor for the array of
>> - *             struct memfd_luo_folio_ser.
>> + * @nr_folios:   Number of folios in the folios array.
>> + * @folios_fhdr: Pointer to KHO vmalloc descriptor for the array of
>> + *               struct memfd_luo_folio_ser.
>>   */
>>  struct memfd_luo_ser {
>>  	u64 pos;
>> @@ -90,7 +90,7 @@ struct memfd_luo_ser {
>>  	u32 seals;
>>  	u32 flags;
>>  	u64 nr_folios;
>> -	DECLARE_KHOSER_PTR(folios, struct kho_vmalloc *);
>> +	DECLARE_KHOSER_PTR(folios_fhdr, DECLARE_KHO_SER_HDR(kho_vmalloc, *));
>
> This doesn't _only_ point to the feature header. It points to the
> vmalloc buffer of of folios, conceptually. So it should be called
> "folios". Reading folios_fhdr everywhere is super confusing and hard to
> read. Users of KHO vmalloc should be pointing to the KHO malloc
> serialization structure, not to its headers or so on.
>
> The feature header is an implementation detail of kho_vmalloc (same for
> others). It should not be visible to its callers.


Sounds good to me.
>
>>  };
>>  
>>  static_assert(sizeof(struct memfd_luo_ser) == 40);
>> diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
>> index 641a3b4c88fb..6e428df717cc 100644
>> --- a/kernel/liveupdate/kexec_handover.c
>> +++ b/kernel/liveupdate/kexec_handover.c
>> @@ -1378,20 +1378,20 @@ static void kho_vmalloc_unpreserve_chunk(struct kho_vmalloc_chunk *chunk,
>>  /**
>>   * kho_preserve_vmalloc - preserve memory allocated with vmalloc() across kexec
>>   * @ptr: pointer to the area in vmalloc address space
>> - * @preservation: placeholder for preservation metadata
>> + * @fhdr:         placeholder for preservation metadata
>>   *
>>   * Instructs KHO to preserve the area in vmalloc address space at @ptr. The
>>   * physical pages mapped at @ptr will be preserved and on successful return
>> - * @preservation will hold the physical address of a structure that describes
>> - * the preservation.
>> + * @fhdr will hold the preservation metadata.
>>   *
>>   * NOTE: The memory allocated with vmalloc_node() variants cannot be reliably
>>   * restored on the same node
>>   *
>>   * Return: 0 on success, error code on failure
>>   */
>> -int kho_preserve_vmalloc(void *ptr, struct kho_vmalloc *preservation)
>> +int kho_preserve_vmalloc(void *ptr, DECLARE_KHO_SER_HDR(kho_vmalloc, *fhdr))
>>  {
>> +	struct kho_vmalloc *vmalloc_ser;
>>  	struct kho_vmalloc_chunk *chunk;
>>  	struct vm_struct *vm = find_vm_area(ptr);
>>  	unsigned int order, flags, nr_contig_pages;
>> @@ -1404,13 +1404,18 @@ int kho_preserve_vmalloc(void *ptr, struct kho_vmalloc *preservation)
>>  	if (vm->flags & ~KHO_VMALLOC_SUPPORTED_FLAGS)
>>  		return -EOPNOTSUPP;
>>  
>> +	kho_ser_init(fhdr, kho_vmalloc);
>> +
>> +	vmalloc_ser = kho_ser_payload(fhdr, kho_vmalloc);
>> +
>>  	flags = vmalloc_flags_to_kho(vm->flags);
>>  	order = get_vm_area_page_order(vm);
>> +	vmalloc_ser->order = order;
>
> Nit: Why is this moving around? Seems like a stray change.
>
> Also, renaming preservation to vmalloc_ser adds a lot of noise to your
> diff. Perhaps keep it as-is for now?

I tried to make it clear that each structure is serialized individually.
like every *_ser comes with a hdr.

>>  
>>  	chunk = new_vmalloc_chunk(NULL);
>>  	if (!chunk)
>>  		return -ENOMEM;
>> -	KHOSER_STORE_PTR(preservation->first, chunk);
>> +	KHOSER_STORE_PTR(vmalloc_ser->first, chunk);
>>  
>>  	nr_contig_pages = (1 << order);
>>  	for (int i = 0; i < vm->nr_pages; i += nr_contig_pages) {
> [...]
>
> -- 
> Regards,
> Pratyush Yadav


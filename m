Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8548D606A31D
	for <kexec@archiver.kernel.org>; Tue, 15 Dec 2026 11:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zm1KP4ie;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F2qkf60H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4FBEUJWjTqa4kfL3rIV1w4iXML0O1tfA4jMyjshrpyY=; b=zm1KP4ieAwRaYh
	LElhgj8uGaSttAnYu89Wb4CFjYW1MFuV/A6MEurITNFQHyeozFglLAGZ32BnWsD7W5iSY4QEw5LR0
	4wluQ+zLRUcLx+RBhPjcKOcP4HKtj4oLHfsQl/DtHjTJ4TAQVhxPDhbjOv77Wfu7OR0nYCgQmli9T
	a3eLVZBfYpgUgREU/IEsu8ZRw7/CH/e5FqLGh7QwHQZy/IEMgCsHJhCNIsPVz9XgwPP5CcHB95U58
	tG8eHEhCoCaeV1YyJJja8yX9LN/Etb164sen3Bd44sRYvMpcxejnnEnNsgWGVl5DpaNfP0DSAVbzd
	CJQXiqwh1hbaaK5/d6Hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQaS-0000000AJS4-0gLY;
	Tue, 15 Dec 2026 11:20:52 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQaQ-0000000AJRQ-0g4I
	for kexec@lists.infradead.org;
	Tue, 15 Dec 2026 11:20:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797333647;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4FBEUJWjTqa4kfL3rIV1w4iXML0O1tfA4jMyjshrpyY=;
	b=F2qkf60HbLgP1Jjr+UzAnoYeVl//pt1wmFW3M8k/nHYcYOdmh+fai9g4ptFhSk+GhYszKk
	/OVGf4KiGh3U/OVVeqHZDkubykzTjMzTo1YfBj1yympIDjHN1gQu/JPaKtzw0jqF/tfsou
	0zI79lMz/MrWZZl8b50iV9r1TX4cy9A=
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-414-59vs4r_yOkifS9yEsjho1Q-1; Tue, 15 Dec 2026 11:20:45 +0000
X-MC-Unique: 59vs4r_yOkifS9yEsjho1Q-1
X-Mimecast-MFC-AGG-ID: 59vs4r_yOkifS9yEsjho1Q_1797333645
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f053f95aadso8327275ad.2
        for <kexec@lists.infradead.org>; Tue, 15 Dec 2026 03:20:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333645; x=1797938445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4FBEUJWjTqa4kfL3rIV1w4iXML0O1tfA4jMyjshrpyY=;
        b=eXNUxnjQnKc9tVtvLSKgY6x5oz81150dAHlZ3fOSEijgoaXJpr1lRWd3d4EQhVYB9Q
         /h0dGbFur618bZUEUtEodoMOMPpuijLE0Plh1wllrTjuKZYegaN15IWBtef7fgmca+kH
         tJbrrbnOfwTWQvJkbeG/SMfZjV31Szo2Ihz8aN2yIDNa1n/xsj03Kk56UKdiNhZVSUVO
         1yy4M0Hoe215eq901TB4ffaCivZXigxk5z9+vEqALyHX2IvH1uO9FlA/c+jgpgkogj4b
         YlhAMmKplqTb7Eh8OIdKLen6EhOqJrzW3Rq5lQJGBQBxq/YyP/S2H/J0fVX+LCej6wtb
         Kx6Q==
X-Gm-Message-State: AB4q+uGl2Lhm4eOj59g5w5QyE1ha/v1IOXtIK4PcFDpYjp7KQNa8K8M5
	rEDUf83s2/DD4ru6Tsc/lguvESzHlL/3frDTBWMzsi6uiuf78KtM5rf3A1RxM85UAsUqKiXrlpV
	ZEtx0/jAKVSbZVuMGpqggsqnD+qMFVan5UzmTPlPfHRsM9wX6Um3zNONdJ4OScg==
X-Gm-Gg: AZFdTZfojclsvG158lMw/+/UWU3TrLwQsDIJWrOecMbD80RZkcirQAB7LU6y01fK2Sp
	owEA/adIRyTh2UlvdqsSki5GzxrCZ4hSa7C9n74ICmG+ZFiEoCGehEZ8EU9wJFhnpvYHXaVL9vV
	uReDgbiNY0Ru8QPTq/Ii4ocAYeI+NpcHCb55UnQByxMazm3NtxMxUuA0mpETMggyh239Q5XWSPl
	Y2KKy4DUECOdMMxssqBQCmsf9Spda4bPUEDXIWVIT+3qIpvnXiZ9W37wjMNEuqLlF53Xw9l757r
	Sr2nV2d5pvQIyaJQgF8Fyr8LGNiYYo3muvg7YRgAGUXO3gV16s9Cnq7+xZ/uEe30bwAP7PVhBxO
	EZrznAcacr0O36GpzU/5XKqBES5+fgyM0ahqr7Bnt6u7eFDt+3kIxAIs5LnTX+Xoc27LmWtNZO4
	ekjBYt8n1yZ1xj8DBTSz09JtQd7HFRiGvZXzYsEK/kIi/EkXOgUk26TLE=
X-Received: by 2002:a17:902:e889:b0:2f1:2761:b2d4 with SMTP id d9443c01a7336-2f504420c0bmr18344195ad.1.1797333644766;
        Tue, 15 Dec 2026 03:20:44 -0800 (PST)
X-Received: by 2002:a17:902:e889:b0:2f1:2761:b2d4 with SMTP id d9443c01a7336-2f504420c0bmr18343895ad.1.1797333644265;
        Tue, 15 Dec 2026 03:20:44 -0800 (PST)
Received: from ?IPV6:2401:4900:1f29:b5c5:b0a4:46e7:3e87:8cb1? ([2401:4900:1f29:b5c5:b0a4:46e7:3e87:8cb1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm16100585ad.49.2026.12.15.03.20.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:20:43 -0800 (PST)
Message-ID: <f92620d2-8349-43e1-a1e5-8f5dd2a04ca4@redhat.com>
Date: Tue, 15 Dec 2026 16:50:38 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memfd_luo: avoid invoking OOM killer when migrating
 folios out of CMA
To: Tarun Sahu <tarunsahu@google.com>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
 Mike Rapoport <rppt@kernel.org>
Cc: kexec@lists.infradead.org, chris@chrisdown.name,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org
References: <20261210074617.442306-1-tarunsahu@google.com>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <20261210074617.442306-1-tarunsahu@google.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: dXuJG7dnKdHbeA9vaQX-Iga5H-UBiNBU9j_nLRWHIC0_1797333645
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_032050_278960_8B8D4EC2 
X-CRM114-Status: GOOD (  25.48  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tarun,

I read the patch against linux-next; I did not run it.  The flag looks
right for the migration target, but the comment and changelog promise a
bit more than the patch does.

On 10/12/26 1:16 pm, Tarun Sahu wrote:
> memfd_luo_migrate_folio() migrates existing folios out of ZONE_MOVABLE
> and MIGRATE_CMA (including KHO bootmem) before preservation using
> GFP_USER | __GFP_NOWARN.
> 
> Because neither __GFP_RETRY_MAYFAIL nor __GFP_NORETRY is set, an order-0
> migration target allocation (including order-0 folios produced after
> splitting a large folio) can enter __alloc_pages_may_oom() and invoke
> the global OOM killer when non-CMA ZONE_NORMAL has no reclaimable pages
> left.
> 
> Preservation is a recoverable control-plane operation. If non-CMA memory
> cannot be freed through direct reclaim and compaction, failing
> preservation with -ENOMEM allows userspace to handle the failure
> gracefully instead of killing unrelated tasks.
I think that is true for the migration target, not for preservation as
a whole.  memfd_luo_get_folio() fills every hole with an order-0
shmem_get_folio(..., SGP_CACHE) allocation; under PF_MEMALLOC_PIN it is
GFP_HIGHUSER with direct reclaim and no __GFP_RETRY_MAYFAIL, so both
OOM paths are still reachable.

The vmalloc array/realloc and the KHO metadata allocations are
GFP_KERNEL and OOM-eligible too.  If OOM picks the caller there,
.preserve() never returns and a memfd that another task still has open
stays frozen (SHMEM_F_MAPPING_FROZEN).  Could the changelog be narrowed
to the migration target, or the other sites covered too?  Skipping holes
with SGP_NOALLOC would also remove the biggest source.

FWIW, migrate_longterm_unpinnable_folios() in mm/gup.c uses the same
mask, and before that commit memfd_luo went through memfd_pin_folios(),
so this was OOM-eligible before the Fixes commit too.
> 
> Add __GFP_RETRY_MAYFAIL to mtc.gfp_mask so the allocator still attempts
> full direct reclaim, compaction, and retries, but skips the OOM killer
> and returns -ENOMEM to the caller.
-ENOMEM is right, since migrate_pages() failing does return it. But the
comment makes reclaim sound more complete than it is;
__GFP_RETRY_MAYFAIL just retries while reclaim is making progress.

> 
> Fixes: db8da4fd667e ("mm/memfd_luo: don't use memfd_pin_folios()")
> Signed-off-by: Tarun Sahu <tarunsahu@google.com>
> ---
>  mm/memfd_luo.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
> index b8b995f65e8c..91aa938299b8 100644
> --- a/mm/memfd_luo.c
> +++ b/mm/memfd_luo.c
> @@ -138,8 +138,12 @@ static int memfd_luo_migrate_folio(struct folio *folio)
>  {
>  	struct migration_target_control mtc = {
>  		.nid = NUMA_NO_NODE,
> -		/* Not movable, so the target is neither in ZONE_MOVABLE nor CMA. */
> -		.gfp_mask = GFP_USER | __GFP_NOWARN,
> +		/*
> +		 * Not movable, so the target is neither in ZONE_MOVABLE nor
> +		 * CMA. Exhaust reclaim and compaction, but fail with -ENOMEM
> +		 * instead of invoking the OOM killer.
> +		 */
> +		.gfp_mask = GFP_USER | __GFP_NOWARN | __GFP_RETRY_MAYFAIL,
For an order-0 source this holds.  For a large one,
alloc_migration_target() swaps in GFP_TRANSHUGE, which carries
__GFP_MOVABLE; the target stays out of ZONE_MOVABLE/CMA only because the
memalloc_pin_save() scope in memfd_luo_preserve_folios() strips it.
Could the comment say so?  The OOM part still holds
(__GFP_RETRY_MAYFAIL is not in __GFP_RECLAIM), and moving the pin scope
here would be worse: the hole allocations before it need the same scope.
>  		.reason = MR_LONGTERM_PIN,
>  	};
>  	LIST_HEAD(source);

-- 
Regards,
Mukesh Pilaniya



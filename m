Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3470606A33D
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 18:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v/inXK/H;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c/uFjnGQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:MIME-Version:References:In-Reply-To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=; b=v/inXK/HuZYCmV32fkNsB7dVYA
	Xn4A4AlLPaLfrZd3N1zQ+yvKlmBbCHPLLXA1OzyJSw8BAuM/WmVgP+kuBMFe6yOk+qbNOK2cvHTBq
	OLuNxF5SVPaXHXVf3/kDPtyFykDOVs0fv7pPiM6wmt5mvJSRnsRVwcaAejdvx/6bQLyFs0uW/2wSx
	4p/LL3cDyXy/VYPACfw0Z42R95O/xQByvYpPMH40F1TNOznaH+rLNwGAWfyaLh4SLjM8Z73KTnaqr
	J7EAVA+QeqImmpM8RA52yxq5hoX0KNzgK30BoDvhpu+6H6FrCBmBs1TPORKU4obGAJEyyqFnvHJF7
	ysCE77Fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBDh-00000008fU1-2LiJ;
	Mon, 14 Dec 2026 18:56:21 +0000
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBDe-00000008fT6-1jkf
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 18:56:19 +0000
Received: by mail-yw1-x1135.google.com with SMTP id 00721157ae682-8b2f7573eafso3118617b3.2
        for <kexec@lists.infradead.org>; Mon, 14 Dec 2026 10:56:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274576; cv=none;
        d=google.com; s=arc-20260327;
        b=Sgwv7tUrVbfMjGZ44hqhs7siinDeZpx78duKKMfUR8XjlnsOnlVJ/3haWsEBwQs0Qr
         uy0Nm2QTC7z4v/Vh8GcxUgm4x+tAZYJLpUeALOlXv8+utf5iMl//qW57/CH6zQGtH2YK
         WyQxiO/7Yjb+/3V4RCI4l/ZZnGZAvtKVC4PGtfvtKvMgtIxmd5aRMGaT3bULPFjXesou
         AHO0cRnsNAayGyd2s13V57OTSHFzdUzMbUB998O7o4kqoMz9nbhQSJCoqo5y71WQAbtt
         J+hqVyTjEyNQGS0iyzgXEMrftxP86U0+A/Omo5uGNmxfJeYUHQDaZfXU+oZUdI/kZe6O
         y95Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        fh=q+dbpJ45FibGfA6FlPBbbSH6ITGN+2L3NcoaoftnGUs=;
        b=CygnQTHGG5+1KbLnke141sr+akB/G/6ExsoCf0ONV69L7OpmOKVgtba52Jm3YZdEMh
         gDidEpezVIN8QNcZsyGvmWgYaW0CsSdaflcLJ7kepbSejNgGofjkR5g9BR2nVx1ysaFu
         wUeilmxqfH5vGDmmWkFZu2XXJCuk/mEEw/0LsZ6Pyi+Ly07gKQdeyO1oWyUXmHfqV8DV
         EyFk6//a20Fx/Us1BS2CBTexQQh8y6bQKGXXHKNsmrJwTlGGj34XaYAVWrzJRd2DIEaF
         FkJJunEtNpB/M9cSq+Xy6dKgFEDB0bh/6qLnZY8JfTZius21CRFrB9eljwHoWbSj9Ksb
         VArg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274576; x=1797879376; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        b=c/uFjnGQVSsHez3/kC5gs3V9kviChFxMLTPoUnYr1peYoKVkMGJkga2hqzuKIZPr4e
         +QF3VUnBMtVbr2+0vTQ9vpmJQKcYNzxo02VhOZJAh8Iq906XErQs0VYW0nj2FSoAMNzV
         K1XezKMjaF7OzpiyZzKZwl5+jy2/vqGeHp0MWqKWhaFI6CgyYFRvXYbdBZjxv4H+03q6
         A03ATjf6ZKoOOdo284/8mzs3YwHO8U3NVXPlM3bk/nytopNFBLpaPcz8H+H36oDDjPfb
         ZLSGspSKh7eO4NYIC8ZEvySl9S1F7JuGKe8b3RoOZ9Dui76wME/EWP+02v/6/cSJ+sxN
         +AIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274576; x=1797879376;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        b=03vtLqhFDDCLf4RzXT3+VmPAsDnUwXfPcChTUAZJY4MB91LItbfDqNw1GY4b9VDfax
         3eMECapu1o0Zrr7Wtf12t2sreLk2XurtPrt3d+OF7oLHblwERMLjbvCGlagnlHNgm/WL
         ltWBsh3OoKpGYiNgt8gZlWytv7UyE3PM7busl69DF7FzhMoOdeEC2BlWZcuLDn15bDTA
         5jvv0Z6w/WbB1E6LVn+BwjMoRsIZ9XLVfgIp7BGeqhDHh5KzIQeifQBjzSqnQR0woJLp
         UNHQBGKC+Pkwjc0aYr/+HGqOsnaxqHxrA59mcVLe6L7mwCJC1WxsUcRUANzPLK9ZPGRo
         SiVQ==
X-Forwarded-Encrypted: i=1; AL+hErE0PN4aEDws7ga1tMkx3eubpxxuusDiXthyjRQbJ5orQx3ANziK/TeYXcH2dgf48DbO05pHSA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFPkpo6B74k+PNypwmHAfylBzeDWiEOWq7Ll2dhHHMXU9voIwnk
	7OMBeJZt2z03XrWPB82I1bveSKyKXUxjjixpCmc7g2GTmBHwErSHisKYdyqiBPEBMvTm4f5FIV/
	twy3HgvjA3eXb9510ntl+80iMoGMwIhA=
X-Gm-Gg: AZFdTZc7BB32CU/YdwFTo5YcKDnugUfMg/kzUeJ21GfObGkhohZCwyKziD3eWcUvibN
	wH0d8fGDdHOZKnvpfgyypdAc0hbcq28Yukku1zHGp3qcFHvZO2z6QHXnbRKp4Znr+wt4DpXyIIJ
	HujCQlAerMC1qrN+YpUDSuHFdhHmiozR4hmyCp5M3vdHMLjPpvpV/9bNoCnUiypdJpRqPUQPLbQ
	we+CkutrE/NnwZtwtTT1DGFfWG/CuJocHtQ7zMkuRCVamZ0TRxdZixal/eBueF9OyGxQYFUDZ3m
	yjsBsnz1qLCYgDIAxP0bOR2cNyLetg8hCIRWq/GFc2RNU0AvKiJyVK2vgQ0HufetG4cRlOMjU56
	NjJfUYLmHoZhKWFZADP6WCU9KkETCBgPFrDJB7Zkle+syB5cLIu3n97h/
X-Received: by 2002:a05:690e:12cd:b0:67d:a798:40af with SMTP id
 956f58d0204a3-6805e8e2d7bmr7642148d50.4.1797274576460; Mon, 14 Dec 2026
 10:56:16 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:56:15 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261211002027.1385448-2-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org> <20261211002027.1385448-2-jeffxu@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:56:15 -0800
X-Gm-Features: Aa3M54pmmB64jaw7QtmlDkni1TNsxGezhpAc15IBuPKS9tP0HRr4SAGS6zLVZco
Message-ID: <CAPAsAGzhyOjUVRqAOCs3tB=+LKY3NVt8jD1KQ5UnKEF4jSY0Cg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Alexander Potapenko <glider@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Marco Elver <elver@google.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Chia-I Wu <olvaffe@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Ian Rickards <ian.rickards@arm.com>, Jann Horn <jannh@google.com>, 
	Jeff Vander Stoep <jeffv@google.com>, Jeff Xu <jeffxu@google.com>, Kees Cook <kees@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Collingbourne <peter@pcc.me.uk>, 
	=?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Tomasz Figa <tfiga@chromium.org>, Will Deacon <will@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Miklos Szeredi <miklos@szeredi.hu>, Baoquan He <baoquan.he@linux.dev>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Allison Henderson <achender@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, linux-mm@kvack.org, kasan-dev@googlegroups.com, 
	linux-arm-kernel@lists.infradead.org, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, kexec@lists.infradead.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_105618_463748_AE8F3F9C 
X-CRM114-Status: UNSURE (   9.55  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jeff Xu <jeffxu@chromium.org> writes:

> Move __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to GFP_HIGHUSER so
> non-movable user pages also skip tagging on allocation and poisoning on
> free under CONFIG_KASAN_HW_TAGS.
>
> Pages that userspace can map with PROT_MTE must not carry an in-kernel
> KASAN tag. Otherwise, tags cleared or written for userspace mismatch
> page->flags and trigger false positives when the kernel accesses the
> page through page_address().
>
> GFP_HIGHUSER_MOVABLE already sets __GFP_SKIP_KASAN, and arm64's PROT_MTE
> paths rely on it. However, since commit 25c17c4b55de ("hugetlb: arm64:
> add mte support"), HugeTLB pages can also be mapped with PROT_MTE while
> htlb_alloc_mask() still uses GFP_HIGHUSER for non-movable hugepages
> (runtime gigantic hugepages by default, or any buddy hugepage when
> CONFIG_MIGRATION=n). Moving __GFP_SKIP_KASAN to GFP_HIGHUSER fixes those
> false positives, as well as the same mismatch on GFP_HIGHUSER shmem
> mappings.
>
> This also speeds up non-movable user buffers such as DMA-BUF and DRM/GPU
> allocations by skipping per-granule tagging and poisoning. On an
> Armv9.2-A device (6.12 kernel, kasan.mode=sync), 32 MB
> /dev/dma_heap/system alloc+free latency drops by ~80% (~59% alloc, ~98%
> close), and an app-loading OpenGL benchmark improves by 15-23%.
>
> Trade-off: callers that access GFP_HIGHUSER pages through
> kmap_local_page() or page_address() (such as ramfs, pipe/FUSE buffers,
> kexec, and RDS) lose HW_TAGS checking on those pages. None store kernel
> structs there, matching the existing trade-off for GFP_HIGHUSER_MOVABLE.
> Generic and SW_TAGS KASAN are unaffected.
>
> Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> Cc: stable@vger.kernel.org
> Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>
> ---

Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>


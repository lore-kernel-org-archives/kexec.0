Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12EF9606A31D
	for <kexec@archiver.kernel.org>; Tue, 15 Dec 2026 17:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j8oxF2UU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEDYUbl6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5YVBIKO2QTsrMyokrolYKR2tA4kfKhbCje1eiERtQUE=; b=j8oxF2UUEQC5j4
	ZI4LkpEi5mmVWPP1BAXCBRIt0M2pDreVSlRidxNiKqnLUssToctJLNPsQPCHqGuEapYTPqZBnIU4V
	hglYdcUkrAQeU4js9M7EwUkjOxZiwlYH+xcdjUR1k6XZZfUPvbTct9f8bBXuXXZV8agkdW2c1mkfk
	jT83+AGsVefT0WDR5OQVedjKi11zosKzBJYcmiHB65c1ljbgbiZvx2sUpUgEj8RPy50/lJg6f+7u5
	tTK6/dkvlnEQrgHQDmry5zkRypAI1eoMwFpwTHDlngsKELZjpZrK7IBpriFxEZE/a6TNKZyG2cGzr
	sMg8H5RslsM4mWmEh7PA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWW8-0000000BJTG-3ql7;
	Tue, 15 Dec 2026 17:40:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWVz-0000000BJOu-45jt
	for kexec@lists.infradead.org;
	Tue, 15 Dec 2026 17:40:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6DE1B4391C;
	Tue, 15 Dec 2026 17:40:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB1121F00936;
	Tue, 15 Dec 2026 17:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356439;
	bh=5YVBIKO2QTsrMyokrolYKR2tA4kfKhbCje1eiERtQUE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eEDYUbl6knZ1uyXOksElMo5CzUh9t0p829sVB7hNf4XtwDUCB9synIyCclJQmYQga
	 5OEyIs+FbHqBgPhzIYVCZifNBgCqnQLlCbD12I7OGBbfeO5k4yEqKUaJ3UGj6nSVi+
	 MN+cxQ/8QDieVEJmLt6McroQFjfic7TkyfBxj56N9kjpZe1sUIgRlPr0gKBywl5SbW
	 pqhdzgIMYfPfBlukIis13g2rA2ujErLJpqVs39RUMQkfTPxiHdSCGwfDQet9kDPNcE
	 doJn4Md8CPnIUU1E1bgV+Jl+/Rfg0ZvJIL5TUOQbbKzkrmYaxBdtjrRgTBEYhFQotI
	 ez58SD/YDDjDw==
Message-ID: <sashiko-outbox-271179@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] crash: fix wrong reserved CMA size in log message
To: "Sang-Heon Jeon" <ekffu200098@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Baoquan
 He" <baoquan.he@linux.dev>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>
Cc: "Frank van der Linden" <fvdl@google.com>, "Jiri Bohac" <jbohac@suse.cz>, kexec@lists.infradead.org, "Liam
 R. Howlett" <liam@infradead.org>, linux-mm@kvack.org, "Michal Hocko" <mhocko@suse.com>, "Vlastimil
 Babka" <vbabka@kernel.org>
In-Reply-To: <20261214174009.95841-3-ekffu200098@gmail.com>
References: <20261214174009.95841-1-ekffu200098@gmail.com>
 <20261214174009.95841-3-ekffu200098@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:40:38 +0000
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crash: cma_get_size() 32-bit overflow causes CMA
  over-reservation
- [Low] crash: commit message omits loop and failure behavior change
--

commit 02247abca935dddfab89a841cdebd35e795a7ac6
Author: Sang-Heon Jeon <ekffu200098@gmail.com>

> crash: fix wrong reserved CMA size in log message
>
> reserve_crashkernel_cma() prints the requested size, but the reserved
> area is rounded up to CMA_MIN_ALIGNMENT_BYTES.
>
> For example, crashkernel=3D128M,cma on arm64 with 64K pages prints
> "crashkernel CMA reserved: 128 MB in 1 ranges" but reserves 512 MB.
>
> So print the size of the reserved area instead of the requested size.
>
> Fixes: ab475510e042 ("kdump: implement reserve_crashkernel_cma")
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>

[Severity: Low]
Should the commit message also note that this changes multi-range CMA
allocation behavior, rather than only the log output?

reserved_size governs both the allocation loop condition and the failure
check afterward.  When fallback halves request_size and CMA rounds it up
to CMA_MIN_ALIGNMENT_BYTES, adding cma_get_size(res) can stop the loop
with fewer ranges and report success where it previously warned.

> diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
> index eee37a11380ce..84b8d31cfc558 100644
> --- a/kernel/crash_reserve.c
> +++ b/kernel/crash_reserve.c
> @@ -500,7 +500,7 @@ void __init reserve_crashkernel_cma(unsigned long lon=
g cma_size)
>  			crashk_cma_ranges[crashk_cma_cnt].start +
>  			cma_get_size(res) - 1;
>  		++crashk_cma_cnt;
> -		reserved_size +=3D request_size;
> +		reserved_size +=3D cma_get_size(res);
>  	}
> =20
>  	if (cma_size > reserved_size)

[Severity: Medium]
Can cma_get_size(res) overflow on 32-bit kernels with
CONFIG_PHYS_ADDR_T_64BIT and cause reserve_crashkernel_cma() to
over-reserve CMA memory?

cma_get_size() returns unsigned long (cma->count << PAGE_SHIFT) instead
of phys_addr_t, whereas cma_declare_contiguous() takes a 64-bit size.
On 32-bit PowerPC with CONFIG_PHYS_64BIT, crashkernel=3D4G,cma succeeds
but wraps cma_get_size(res) to 0.

Because reserved_size no longer adds the 64-bit request_size, the loop
repeats up to CRASHKERNEL_CMA_RANGES_MAX, over-reserving up to 4x the
requested memory and falsely logging a failure warning.

Widening cma_get_size() to return phys_addr_t via PFN_PHYS(cma->count)
would avoid the truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214174009.9584=
1-1-ekffu200098@gmail.com?part=3D2


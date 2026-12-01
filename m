Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 581AA606A31A
	for <kexec@archiver.kernel.org>; Tue,  1 Dec 2026 18:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oxc2qgLG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gFa2gJVh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:MIME-Version:References:In-Reply-To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=; b=oxc2qgLGyvN5wHqTfTSLL3m1nN
	NxnFmUZt3iRVBFY4BP81vb53/+sp6mRkhvlkLa07dWheGPqRpPcy4S/hLFhkgLP38JxEOakvqcZwn
	rPpovjDaqxtjJLuBjeIlTpq8m1L4jb2FlTLsjpY/ySRWU6TSkerJnKilnoD5FWf7GvfyQ48PNVatW
	rw/j9zIHOwYew1KIz2vP6TKQvj3QYuKi4QVT9cF+rKcE8Q4YXkFrGhWzTTVRYGh/PVJHWJ+gjcR27
	UgADRHzKkrAffKvK2p8263pbWeXMWPxnOx5Cy3Sg2XQ3mHHMt81vwafb2qyGiqPEkB860JeezEcVX
	uL+J69ZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSg1-000000095PY-0HJb;
	Tue, 01 Dec 2026 18:34:05 +0000
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSfv-000000095Oj-1NUw
	for kexec@lists.infradead.org;
	Tue, 01 Dec 2026 18:34:01 +0000
Received: by mail-yw1-x112e.google.com with SMTP id 00721157ae682-8b55af73659so3546617b3.3
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 10:33:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150038; cv=none;
        d=google.com; s=arc-20260327;
        b=LSLt7AfvXZMKBXyx+RBxyucrCSsV8g97nI9PA3dblBblIzHDzaaHsHuNTtCCwBVmkR
         Lo1PIHqUYFc3B7og6j6fIYlrllQMPwGEuRlefD8lqN2RvWx5x12Oo0sMnaCJLPYTUd+P
         2HfK/J9m0Svec6rr+u0NgS51bCjTp8xbTpLKD55Tcus2/YlhSAyuuNufPemSBM0PdUJ2
         znc3t6jHE3dL+KeKtg7jaCd6Dnns+2L6f30W8xzkX4/OaHuylAIGX/UMnze+gj2vJi8Q
         EOb6h/VYfADIgVnu1ZbsUFVvu0CcWR5G3gA9D4pn57VDX7LA6A3p57pako7Orgcl9dEl
         R39Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
        fh=hsqtD/fIaVloMnwZq+8+apwZhWhPCWKEhLCmSTxMGkw=;
        b=MMZCh4zDg5mY0f+Mn2iHqAC2V3ySzW0OKnoHU/nyVKkrEp8Vr8+wl8D/6irUaq8MTR
         Ca0lW4K6edCF5znmcT67ZTARZxaQEwf1WNMsHwf5OGeJ/O1KMfFY0NGl9R7lE5VCsMCz
         G2eW8aNYhro8hHECAmXMxPXyGeu05T3bl8rkaOjzSmPks8KgIy4VRLv4CJjYHwkeCFA2
         Uz7i2wZ3VlpKmsaChsvAmK4Z5OyDg0uZQYf9F97f+fQWLg1DxRir3Ip8pbY9+adDawkf
         S5RjDn1Mlh/tHBYHN1CmXxZ0ftL4ldb1zwGPXi+5agiqwKK5PVBdETMqwJBGqUrjPoAU
         BWAA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796150038; x=1796754838; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
        b=gFa2gJVhK7HVXNRMqvT5j6GPytNFOo46v5EBnngGcsct3yP1XccYmeOjofYXCiPOk+
         tHgnZ09crfcDxvnP9uupaB48fQ45HX3+XkVQZVAikWgbN04KjbyRZUT/EQXHDM59coNC
         aThLn+j3KLkBumbfYVdRqAhOFMlTnVAn49FRtLrcrj1d+VhiV5SIVKh9bXDwA0WCps2O
         44rFst8gwejFgb6GcTO/ua4YFbIubm+unOpGzQINDWIb/rgnrpq/EJ6KLlbhdkxLgldf
         qfPoAGI9imCjMm2PU+b4ibhBwBaFZLOTLFUnIiEbJ5SZ4+icvYJ8WjhNMTTT7UzCBUGx
         ab6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150038; x=1796754838;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
        b=BT/e+8Hz4hx0bYrka6CQtWlr4cNFQuqOJbNp1pF1IwufQTk+0ICmIAQuOsFZN5zU6g
         OX/oUZHTCbaoAA9qpTTXWTQ5k7fmTcXFSGvy4SGGouXwWvYFcReJFdpqVSkkmaNwf8X+
         iNrCT6nJGzV6t5adWnDax/Py6XBMmH+s6mn+0Fo92E/qeual3ucMyAzwDiAmaj7STnS2
         ZT3EwRH2Q7a1C30yEHqBCTKwZxMN8tHSBVceKN4jG3cwmOq93AsT5JZohfLvwtigrC8p
         wh45bdQtO+eLaMkTcoUemut4vrSIz+YWupxUr/+iswnRtDB5zEXYj/00KQFUA+kRUpTn
         Tnqw==
X-Forwarded-Encrypted: i=1; AL+hErGKiBLjdVJyF5mO6MdSj4QvifTu5lsyHRVXxPd7VFhiSqjW/onF1jY3EhuD2SJO0Z5xCOEL/g==@lists.infradead.org
X-Gm-Message-State: APuU4Z9l31OBRDVmstU+gvmq67ULSD1uGnm6P0MwuSI6x0S/aZpILzbB
	x6g4HiaXGEyVxAwIZ0VMn2UDQgnxGBl7G64IM1+JcXieej2Cqj+pDay8qJfyEAtfQNkBMNi1JbA
	LC63Fei5tbrXc5Thvtz4+St/ONM9jwUs=
X-Gm-Gg: AZFdTZeaspOQX8HhPe58revnzyidxqyxTGjrDPPjYmrldJbqOgOeUOuSSOgjy5hBCu0
	AVTxq3yp3UaWc4L14im2P/v9LGO14AjbXh3EHOZLgJF7/p5YgwWMtBGGh84AIjFUYo99EiLS16o
	ASO813hqpF+xN1C7DeTQDe1UFEFsjNq6DhTFgjQcPeWk9Qi5tnRs7GQE5BQgk6viZCeslvmv8aS
	W5a+ghy3HveZ0sLWPLy+tcR2IGiHjhsRgIFeeeEGFjVbwFSArLJd4rwjnFGZojEl9YB8seDuLDE
	z6KQGe5SOnXD9CiFZfi8numNrH53Op8ec735ILYy0rFjAj6FJsRKYJ8wEjkt9Kn5Qx+5+rUtBl6
	ZULuuRbtB0sImRDiraoPL7VlxFY1PoKWVb7k=
X-Received: by 2002:a05:690c:e1d2:10b0:8b5:35e0:62f4 with SMTP id
 00721157ae682-8b5d1dd6f08mr21146217b3.3.1796150037624; Tue, 01 Dec 2026
 10:33:57 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 12:33:56 -0600
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261123033111.2349160-2-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 12:33:56 -0600
X-Gm-Features: Aa3M54p9br_xuffLYcZkUrnlvOgLyTJH_Cfg95cLx74BsMwT563Q-xAgLwfuMK4
Message-ID: <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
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
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_103359_384855_EB265507 
X-CRM114-Status: GOOD (  18.01  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jeff Xu <jeffxu@chromium.org> writes:

> Move __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to GFP_HIGHUSER so
> non-movable userspace page allocations also skip KASAN tagging on
> allocation and poisoning on free under CONFIG_KASAN_HW_TAGS.
>
> GFP_HIGHUSER_MOVABLE already skips KASAN because user pages do not hold
> kernel data structures and tagging every 16-byte MTE granule on
> allocation and free is expensive. GFP_HIGHUSER has the same contract and
> differs only in being non-movable, used mainly by DMA-BUF, DRM/GPU
> buffers, and non-movable HugeTLB.
>
> On an Armv9.2-A device (6.12 kernel, kasan.mode=sync), this reduces
> 32 MB /dev/dma_heap/system alloc+free latency by ~80% (~59% alloc, ~98%
> close) and improves an app-loading OpenGL benchmark by 15-23%.
>

The changelog describes this as a performance change, however for at least the
HugeTLB allocated with GFP_HIGHUSER case this looks like a fix for a
false positive.

Since the 25c17c4b55de ("hugetlb: arm64: add mte support") can be
mapped with PROT_MTE.
Anything that can be mapped with userspace tags shouldn't have
in-kernel KASAN tags,
otherwise it would lead to false positive.


> Callers that access GFP_HIGHUSER pages through kmap_local_page() or
> page_address() (such as ramfs, pipe/FUSE buffers, kexec, and RDS) lose
> HW_TAGS checking on those pages. None of them store kernel structs
> there; this matches the trade-off already made for GFP_HIGHUSER_MOVABLE.

I think the main reason GFP_HIGHUSER_MOVABLE skips KASAN tags today is that is
because userspace might use tags and has nothing to do with not storing kernel
structs there.

> Generic and SW_TAGS KASAN are unaffected.
>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>
> ---
>  include/linux/gfp_types.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/include/linux/gfp_types.h b/include/linux/gfp_types.h
> index c1331bf0b239..bb54c7abfb02 100644
> --- a/include/linux/gfp_types.h
> +++ b/include/linux/gfp_types.h
> @@ -376,8 +376,8 @@ enum {
>  #define GFP_USER	(__GFP_RECLAIM | __GFP_IO | __GFP_FS | __GFP_HARDWALL)
>  #define GFP_DMA		__GFP_DMA
>  #define GFP_DMA32	__GFP_DMA32
> -#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM)
> -#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE | __GFP_SKIP_KASAN)
> +#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM | __GFP_SKIP_KASAN)
> +#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE)
>  #define GFP_TRANSHUGE_LIGHT	((GFP_HIGHUSER_MOVABLE | __GFP_COMP | \
>  			 __GFP_NOMEMALLOC | __GFP_NOWARN) & ~__GFP_RECLAIM)
>  #define GFP_TRANSHUGE	(GFP_TRANSHUGE_LIGHT | __GFP_DIRECT_RECLAIM)
>
> base-commit: d12eccbcb79a4fa35c3aa588eb79056af62eb859
> --
> 2.56.1.750.gf70dc682cf-goog


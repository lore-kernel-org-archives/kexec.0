Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E58606A31D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 23:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2hdKs1oW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2VlsUm3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:MIME-Version:References:In-Reply-To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=; b=2hdKs1oWiKwWXce3MRA7yoiEco
	mNangISIr6976PduqkH9L7RB6g+kAgGtsvcyaXDeDRK40sq0XzEGCmxlVQoM7jCMpI9howwGMPjeB
	hdteXlOR5SxHhG2cawtPj25urkmLht8vXJ9Kn1UA0X0JTjGkHzz9MyEXUFvMWaKw9cxd6DroZE9Zz
	krTXIduaEXuyB69k2jRTYGm6BC4K6+V+EoBpvAwizp9xDX7pOu0lzhYlMZgwRti10ffXemExJRxIV
	ZgazXoTuNrg4apB6ISDAL2hjOsSXZzW+Y6oPN/STjvkLEwd/j9Pl9pNp/aN/s//YwD66U1wNtc3EX
	L/hSwlgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb4SN-0000000AZ73-1TQh;
	Tue, 08 Dec 2026 23:18:47 +0000
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb4S2-0000000AZ54-1NUr
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 23:18:46 +0000
Received: by mail-yx1-xb12b.google.com with SMTP id 956f58d0204a3-67e4466bd5aso57808d50.3
        for <kexec@lists.infradead.org>; Tue, 08 Dec 2026 15:18:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796771905; cv=none;
        d=google.com; s=arc-20260327;
        b=LIpWQ5KPbzpaiXQZCeEX+VDIuKuUKosFNI8aonpcq48s2SGxCAQVrhdt4cu8EK1XTl
         X/T6UjHGqBAcCKD9PHmKBwX2nFGfdouE5GUSiEteM3GjAIcit+G8PHsxg9yaLzXJTTP0
         iYb+T+2WkJ02TWjQZIQwOgWL4XGuds055QaBm1s9951MqLktz0bmotqZzBgJTcVl1EkN
         8u1ZMYs14dC1WhxNYrrvovhRt6wZxotNNN1XsvI+RMny6zmGsKupWunAwW3u/sAdazLa
         YZuGhvK71Cqhw2+1mUPL7fhZsWnrdABpSzkJR+/XGqDzYJqI4/XvOnhjvdFLzGAhl4dn
         e5sA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
        fh=0S2i0i9OTvBtaZe4zU/YeGK0wAggQnFG4ehQzn7jCPI=;
        b=RFfSjr4hXTYcsvR/ZMEJFHtUpVQpgOUpOImRfyKKl6eLi9DU+PpMbHzW2qfM0t779u
         qxy/BNzhtMrWQoWla2DMInsNfpnHiBaybq/1C7+hUu0WhMB3QFAvBvM3A3UEZ3DjNvBA
         Cbs6jSe7UBEEULdbro8tsIrFALzJqQV/P6OFf3vkC51Swn+IDVt+j5BdUxVHoju4Rz4k
         G4UIqrs7gJjh22s9yFAU2g4EUNVnAwIe1Q9vB6eh+AQitjI4mxdmD+TP3gB72zWJ+f85
         0pRmdiOikOvtGGLz5IRRBA66dPcYFELy0ioTykl95D6Y4Z/HnBVdBY5NgL7OSGN1RIRc
         8fBg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796771905; x=1797376705; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
        b=V2VlsUm3eCd/U7UIlFkMhHgawOJCslq5KJlz/aC/y8OPJGw30IA0iQxCV1+VIJFZYt
         UP3at5n2QzcfDHV0Q5RPPROTj/10yajpZKAExRzaUDciX6+NqdTQQXuLHvotCk7hsuF8
         corD4NxU3IDm4xc6QGjzoLcqVjDSDSDLf3mKNlVof7OO2TUqDuFbrYjn/AmErF8KO7Z9
         6I9n8jGfpkBkES5bwzMQrNLjWqxX6tYj50lvokx4aq3rhDyjy4iIfdG9PADOadBgS2GA
         p2z6aG0N7zDrn/IrI5PY/Nv06y0YUPFmtQ2hbCju4UV5pHdgrOWmgx/qqyEG+bKI0J4S
         VC9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771905; x=1797376705;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
        b=Kb4UlYNoF5p7WANFEsxYPJx9pmw16UVxtsv6aRXSIgd9KM+xNywAUAPq9cF1IcH5DJ
         AnVOTUqqPwx/EzBN3gfnkY4uhbqadeJP7QiWSHlWI+gSXDt2vrNck/qVaR8DjsW9zhN9
         txDcsHYbQ+F6wah2mLFYPVN2046ZfdXjKTfQ0a05BjT/bgOC7CpAr1o8CjKaMPlbGYbR
         9L8l+jvxAb0Rhl4h5gGfoW/FnURW8IFZNKidmOYNZLhH2De4/z/PL8ES70jLecJsKnYx
         FfFwP2Iygrdt8/aQTG8QcK67V4A1a0V39AaAlRoXXRG9gw0BdQo2hwnIcI5nEGsCz0+E
         oOmQ==
X-Forwarded-Encrypted: i=1; AL+hErFUp7TbG8UksopL1z3WLmo/DkztQ/T+VcicwMp7kIzOq9dzrYjHWj9ig37r7ik92UKTwgEDfg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFtXzRlbOrrWyNjwSuPc8FSNMpGPfdhXguUIzR3zDcFND+0XUuH
	OxftbVKVuTexVJCsQjFS8ySxc08OoKUfTioIhgmAW2z0JeIWnfx08cBJ+d1+2ZlLByO+qyFHb+4
	rpbgL7bLYWAN9ZARiRz9Io5v+QuqrgGY=
X-Gm-Gg: AZFdTZc5hv4F+s+C1dt1EIVbp0sjgamQC7fmhc2UlPFxtp63uRYkiBHc1Z7r1XFKCB2
	dbvqXObW4OUCcZHNbDaYUiPvzbBK0VSQaZ11WfoQ2r4TyE43jBlIf4V0DhvDCjc853WY+52+eYp
	BPfyZWmHRBu0WLgjnx0D9YEhfPPzMr8W5k8Iv4+fXhGYcLN/YvUc56N3O3rnI/CvgDFUxIZY0PU
	Blc9ZqospH2SEFX2+pxdGWSaYDnmupDT1M66sFxDGoJ6aZCnbLaoIqW7Rpa9Ef+w4ndtLQMBQIU
	9PAIiBSfx1a69cEOrLQFosBAuK/i+3roFVsqyHyRnRkcV2c517nTiMyM4rdneORVsfqYd4NdPnZ
	zwz9y8h2AQUotZcYN5vremJQvui9AkYG5D2Qs
X-Received: by 2002:a05:690e:1186:b0:67c:f0d:82e1 with SMTP id
 956f58d0204a3-6802d96dd96mr588522d50.2.1796771904935; Tue, 08 Dec 2026
 15:18:24 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 15:18:23 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261203191148.331955-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org>
 <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com> <20261203191148.331955-1-jeffxu@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 8 Dec 2026 15:18:23 -0800
X-Gm-Features: Aa3M54rgXZqU3r1vnCrzkbIXyTbw1_U3lJQuBL0evADN8uNMTIFPgVuqEJZMkK8
Message-ID: <CAPAsAGym1iLFMyBw=RMvdTOa3qUYrf9spYB=1uvL+LUHa9PT2A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>
Cc: David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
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
X-CRM114-CacheID: sfid-20261208_151834_513767_4C1009CF 
X-CRM114-Status: GOOD (  13.96  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jeff Xu <jeffxu@chromium.org> writes:

> On Tue, Dec 01, 2026 at 12:55:53PM -0600, Andrey Ryabinin wrote:
>> Jeff Xu <jeffxu@chromium.org> writes:
>>
>> > /*
>> >  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
>> >  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
>> >  * free. These pages are meant for userspace data (e.g. anonymous and page
>> >  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
>> >  * and tagging every granule on allocation and free is expensive.
>>
>> I think the comment should say that pages which user space
>> can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
>> is what guarantees it for these allocations.
>
> Makes sense. How does this updated comment look for v3?
>
> /*
>  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
>  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
>  * free. Pages that userspace can map with PROT_MTE (such as anonymous,
>  * shmem, and HugeTLB pages) must not carry an in-kernel KASAN tag,
>  * otherwise userspace tags will mismatch page->flags and cause KASAN false
>  * positives; __GFP_SKIP_KASAN guarantees the match-all tag (0xff) for these
>  * allocations. Skipping tagging also avoids expensive per-granule MTE
>  * tagging on large userspace buffers (e.g. DMA-BUF and GPU/DRM buffers).

I'm not sure that the last sentence here is needed. It's rather obvious that
without KASAN it's faster. Otherwise looks good to me.

>  * Security impact: under CONFIG_KASAN_HW_TAGS, kernel accesses to these
>  * pages via page_address() or kmap_local_page() use the match-all tag
>  * (0xff) and lose HW_TAGS out-of-bounds and use-after-free detection.
>  * Callers that store kernel data structures in these pages should not use
>  * GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
>  */
>
> Thanks,
> Jeff


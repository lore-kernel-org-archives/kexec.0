Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE973606A329
	for <kexec@archiver.kernel.org>; Tue,  1 Dec 2026 18:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KD7QsWia;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWjG+PJe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:MIME-Version:References:In-Reply-To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=; b=KD7QsWiawDEOWxxQuLuTLwU85L
	o0IG3+rCLMgcr7L2XvcP1yMqE0OJHDYCq7u4vMqMlEi9PGHB7F2qI1c9XBh4AnnnHRDcrcyX7r1Br
	NYP0VlWHYOE5Dm9Bvgv2+qXEA8P+6vumBaJLCUxlbsRoCR1qbIoVOkTl8wb4A1KQrwmlfVZaVan4l
	Xrh767Wo/E+7hE009UWtfc1k4ElW6407so9HxGtDWYkMUSR9jrl0SB6D1M81TV96TMzQC/jsj0VEy
	QUURYfDG1lRhoU2IKffQ0SSzX/yNm5Ws9ZNKEmK9jwCwK6H8LYrrRDBChxFeXqqqoK+5uSyQoctjf
	PtBA7KCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYT1E-000000097sX-27Xf;
	Tue, 01 Dec 2026 18:56:00 +0000
Received: from mail-oo1-xc2e.google.com ([2607:f8b0:4864:20::c2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYT1B-000000097rl-0rbE
	for kexec@lists.infradead.org;
	Tue, 01 Dec 2026 18:55:59 +0000
Received: by mail-oo1-xc2e.google.com with SMTP id 006d021491bc7-6dc6099b5f1so692966eaf.0
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 10:55:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796151356; cv=none;
        d=google.com; s=arc-20260327;
        b=VLPHYfmoG5x2loBdoztiibgaR6vRmrTLkxsmcxAb6aAsyqJLPIo1kDIjQXeYRjLvuB
         Es1Y3hUvtdJcHZ+2Rwi34ofUcvf3IsZQnFF0aZ5f1qwmqb0AHJDeGmYovQj4xbXcSJnP
         1GK0my5+R1a1ONNVtvPRoEQsv0zFtO/ZmjO8MCumjMTtzYibekSa/AdiwJcN9rXMobHK
         t6iVd8p6d/QzvEQ+rbiYy+HCoWCaDGqkXGn5cYT2MIELRifpJbc670fM0z6YC6JpDuzj
         cHYLmjpUJVTh7P+skBp3RuJ6ztVkstQJq5kgF8LYof1YAhnrRlg34WZtdb4Zhp6er8B0
         gsKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        fh=PXdkGo4ESeqC0eWkZvwEpjZB/Sp8sDcsP+mIIXq1PeQ=;
        b=pJbTFitiG6EroNojyqqvVOXddwLc+7dnomoU7aV6lkNmwWAkwByRS3NonugwvyQbYb
         iu4hhkV/g68/rAoFGFBwOq6eL5xyd+N2grg95YiXo0p6fXUQ85uU/Bl10EPChYC4Mq5u
         yXbPrfKNrpNOGERqwCqi+wp0Im2ICA4mrQ4u+kl728OeY+1Mvfby/PIVc7jxvprT5taa
         hl7mb1wgWDhkOtxBknrhXHDvW5QcWL+Mk4uKZE+ixVYwB6hcYkXJ+jjgEKj6QUsIRp7H
         FViOdMrsHfsa7DFDowOchUB759I0vF/oXSajNhOhm21WDWumMuOyXul39o1ddzosX4Ck
         Yz3Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796151356; x=1796756156; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        b=fWjG+PJeWt0wvvb6FzrfDu5sNIYpV3nhegV/+277WCasgKEh8p0DQ4B3jIPvfsQUKO
         c1s2p/tPTrsAc99WMrjcJgaCLYKJOA06D3ybIccrJhe2fjPfn7qJV3PxjIqBK1pguVFF
         pWUfpl/X3HuzqKTd0v+R3qL0/Ab5WuCRn3Dp4tPjZW6iBl6OViZT4DeTAXkVtXNMyqXT
         gxvTyBx6AfDE4l3EYdDaFpPpOHPxG+INwssh4bYo/ZUZbqPntHHNqvCtFnCqpfQ7lbuK
         iVIC4eZ3tR9NzZSghJerSIhAYo/JsTLaNJ68GNkENMa6y9DGXJXBXLT/TSJqESxbLvNC
         PAOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151356; x=1796756156;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        b=hOk5PZWckeJa3HajiX/80JqbfwRgNAhD+ILhe7piTwK6UA4LqD4UAc2Rf6PI84Httl
         csOUJtqHOqO8F/U7hJvhp2IU5OigQZt0/a6HRu8iaNAJsjsVOqzs8gtLb93l3J6A7GgH
         olj+BsJskgftIlw0mJqQiVB6T5yO+Vjx7lXBQg2yJkR2lmrV16C7pES6+YO1moi8fYPE
         AfGYTz//ip7rlYEhc00kN+St8jIdKIeDCt07H1+CfiOlHUMwQI7BLxTDWntwHkLGnSRT
         F+4+5XcLc4YVzlwJIOwsi9lQlnLWaJsmw/av2/MZft0ANqAG9wDKV2/FGa8TF0NxE3S/
         gymw==
X-Forwarded-Encrypted: i=1; AL+hErGNsTouVl/oq+WfocPCph6gPUnTAGxfdD7hda2CPhEo5Ev0Z99Vh5Ei4QUk0CbsptvLl4VC6Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z/vm0glvM4K2rcGfHcfB6QXVUeFJTGUyIazs7vUKtmNf42d8ghz
	CZP4QBTnZYwLCYESoGYDxC1CfLM1f4NN9FA1gmYFdCmlwmI9HR63NowIjekL778f4Cazyb8+wvQ
	ql++tUiGM76tyF0lYDPp64N5z4KBL+kE=
X-Gm-Gg: AZFdTZfJ3jLpdgdTjWlxioOOFOPLd1MDRRi7YVARTocOrDUBImIdupYlIrrdt4BHc+a
	/yO7MHnv/GzzOL6Wnp9kIf9mgi/zsx5kaKOpok2Z2xC8/AoiXvAXGev2Fak3+pVop2T2348hLdj
	HHp1pK0go6FYsWSiPP9blce0iaNCY7NKvym44oX/7ZlraTDkOkA8HEM6y5nnRLAoHEIpv0a1GuF
	/PEiDgWsFtNAA1yUy0uMI633OeQ+8b2soJnxR9hHPRwTSj4t5yDcTwptJL17IyQJNLeB3ho6HWH
	ZgkXEKjH0rnnP9dHR+sXh+zl4q2JvuIpa5WyyDWTBN1EC3PDw6DfPhZ1urPIoPYsT6B075kPu2e
	3VTl0afrqJn71fh3b5e+KxFDE6HUf9JYALx4=
X-Received: by 2002:a05:6870:390c:b0:4ad:2118:4adb with SMTP id
 586e51a60fabf-4bc82489bbdmr54971669fac.4.1796151355939; Tue, 01 Dec 2026
 10:55:55 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 12:55:54 -0600
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261124195455.164425-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 12:55:53 -0600
X-Gm-Features: Aa3M54q9-3Xh4QgXuX7ZJImq0amEEH8cY-yf3T-XQ_XORccaZ2OgjpCL5nxaaO4
Message-ID: <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>, David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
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
X-CRM114-CacheID: sfid-20261201_105557_252214_E9F470D8 
X-CRM114-Status: GOOD (  12.20  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jeff Xu <jeffxu@chromium.org> writes:

> On Tue, Nov 24, 2026 at 09:10:53AM +0100, David Hildenbrand (Arm) wrote:
>> On 11/23/26 04:31, Jeff Xu wrote:
>> > -#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM)
>> > -#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE | __GFP_SKIP_KASAN)
>> > +#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM | __GFP_SKIP_KASAN)
>> > +#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE)
>>
>> Can we please add a big fat comment above GFP_HIGHUSER, explaining why we use
>> __GFP_SKIP_KASAN and which security impact this has?
>
> Sure, I'll add a comment above GFP_HIGHUSER in v3:
>
> /*
>  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
>  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
>  * free. These pages are meant for userspace data (e.g. anonymous and page
>  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
>  * and tagging every granule on allocation and free is expensive.

I think the comment should say that pages which user space
can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
is what guarantees it for these allocations.

>  *
>  * Security impact: under CONFIG_KASAN_HW_TAGS, these pages carry the
>  * match-all tag (0xff), so kernel accesses via page_address() or
>  * kmap_local_page() lose HW_TAGS out-of-bounds and use-after-free
>  * detection. Callers that store kernel data structures in these pages
>  * should not use GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
>  */
>
> Thanks,
> Jeff


Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8EE606A32D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 23:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JM+Vsc3N;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtEwRgwy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:MIME-Version:References:In-Reply-To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=; b=JM+Vsc3NKXS0vFz/imQQXTcfbe
	RdlgvMi6cXEPaG9ruze5VblwlAVB9sSAkA6nCu9ICKOPSiyYcqunE3ZwqmLEOpU01eTFB01M/YHhk
	RBbAaEpSV2jQcSyKwa5J4kkPZZY2rlXyUB8TqEFmsWOEwPEq9fDWSzhu4E4Np7ZayjX8KcPd6vpG4
	G34ViJZAzVV52ejxoHwYSQQlQHW5Wr+YW8Q/LQij2zRn7vGKjBo4JlDHU3AiqzaHlrhjx8Zy6KlUb
	JqD12FKjozEBPa7CNKVRb175bzMSSsCFQfLnHqTu34wEzWQnJk9IdUGnnVwivA8Hs15dsz1MqC32M
	duQTX+Lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb4L0-0000000AYie-31oF;
	Tue, 08 Dec 2026 23:11:10 +0000
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb4Ku-0000000AYhm-2YWd
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 23:11:10 +0000
Received: by mail-yx1-xb129.google.com with SMTP id 956f58d0204a3-67a70230712so45878d50.2
        for <kexec@lists.infradead.org>; Tue, 08 Dec 2026 15:11:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796771463; cv=none;
        d=google.com; s=arc-20260327;
        b=QJvZgp07Ksgh8udHQLEHebFfOPlrDzl4NE2aYLtEMCD9QL7PpibO6LjcuqrLopvcgC
         tLlLbmNq70QrYEupiseBF8agtxd16twWkae+edBfMvPnqJfS2HXaGcl902/993RHo/Dw
         O8laC6uBgd2/ngBOPiMnTSQjV4+IwWoPioJKdCVMzK5vx604YOjRdyTYsC2+13cwRovs
         0vtfty0Ok/6PIH8qlRUGeDUVWW0I+escKNcZikewLquJBE0Mr2ngjuFSRc49Gaqch+bA
         /F8wzI/+1Kta0uS/VVpYcrhmlxeZvKvIZ857n4HKryYsAe567gKHgxU7fbevxiHVa91c
         mxTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        fh=lfRHN8Ngz0Vqrpnb1+ws/qgbjBEZQQekO8oiRrufGSU=;
        b=EfRaYkrpsJxKACi3TGsHfu413gTCgtmI3/gjkvY0lZSEC9aDXBTxjsbVfxROIdIzxt
         q104TkO6uC17N4A5Zrdq1LRe8xuatCrO8vQZErVPorz1UlhuQC1DtCHuuaf6X6P028eJ
         UPUxDFCc31eNX+qNHAAIJFAKuE+puamXexasc0mRedBItAc6iGrkewK8zu4mjahvvZFo
         /b/9QkBdZDo6iKmtmqcCdVhqs91dA+fByWrx6QCnwxDH40krRE4RJ/Z/q6tB5prTSzVf
         nDSTwraWpiW9vZW7gOWaFV6dLcnLkFRz5aPXRwkYrab+uitTr9fw188K6qUisv75muyG
         EfRA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796771463; x=1797376263; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        b=vtEwRgwyy49FYC8m8cwUopCoNPxs2L93fkYh9wEEBCYGLW23S57N3z/7yjBsI3dHuw
         QbcOw0LIGKn1r5vojufDoOBP+IcSauLc1Iz86RiWz09VGtEY/ghKA29fpTH+NpxHzKHD
         w4cm2ksBxygNQb9RYBIv0P6mV5urO9E45HPCQrtTWQUu5Yr8wXYrtnJgaVeYk42FNeCG
         6hkGMGsKTeWmcww90wF2xuniFcwIPMIj0kDqG0Us68gvgcd2rhklVu+rNV21weSYb7Ib
         ctUsh7oFltNig0owJEGlQ9oOBHYExJqZ0SJXa0usujnDiYpXbOVWaZsp4qlN+rLKPUDJ
         YMIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771463; x=1797376263;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        b=dgkF2RxCleEQKKtpxkRGjJqBsgIZG9uCbtkhTGg3SPCAm/5q2dseYtO+oJdHhqEB/t
         Hx8Mvf10bpB0AiOlgU6Ei53BXsoIYNjlsFVqNC3w0DI6zwjoSYxqfbAmPnWAfB0K2qZy
         1YfYw6vVzyaN7yPCQb44q9h97dtMkN42Ql01s6DIUjbq5yFInl9ETFKUG8+yCpSCylZ9
         xKF7EQsdcpRb0DR+Xo8Duu7hYzelnfyg07mhJDl68zFDJ0g5dPaXonscl7sytZmS0W4+
         hG3aJYEzJiXSMrxUPyJBPZ+7cWz5RGWRsrmeArMXXp7YJGWJpC0oP+vXjgLD7lRA4TLl
         VCHA==
X-Forwarded-Encrypted: i=1; AL+hErG1Ho08Rl2MoxWTM4pBIaBXWJg+nI9RW/veIFxAA83TKYX2t6BMCIL4GLo2XmvY9V4eiZ8QqA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFhG823qhgtqjU0miINOOWB71W7rQQw6aDikwEtshOjX20EzeuU
	jogBwOEvs3Hj+pwJ5Ng3DAkBd6AOyR/Gye2lKLyn8SYBWYJycJn1TSxsUSy56Fe3KVApqFO4P6N
	tzULML1dsWwdIuy+QkWjD2My/Yb6bCK0=
X-Gm-Gg: AZFdTZdP8/ObPBxNnSXQJN7bHG0cgLyY7HwCcpDGdns9DENPJcTLjtl7Ih4i+njUzVR
	iusCV8gBQyI2WwJJHjjwgDytSMKmzSm43VuHx788fQLrP0UGbUaVS2V6xPPyfWRDOAGl/Yb1n4T
	LjEDYkRgGpnbwWGpOwg0SbEZ8Eq114IBXGSbwBIE4O4r6VHUv80ru05Es2/2v0mYsURlWq2TnDO
	PxlshbvtI9omZkyIDhNLD3rE9QNJd4W/7O9AuIOVv0UdwPw1CfIQYI3PQx89OyhUp+BnA3cW6oy
	dJ+uGGFB+ZGi+C6ugHugcp1/mSvroWOhSoXpPrx4da5mPx1afBWKMq+4f47egnLeb/TjnGrGJx4
	sNHebWZeLopvTqdG3BbulgqgavvBMwOAYC1kd
X-Received: by 2002:a05:690e:1389:b0:67d:b1bf:c41a with SMTP id
 956f58d0204a3-6802da88a6fmr652754d50.3.1796771462871; Tue, 08 Dec 2026
 15:11:02 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 15:11:01 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261203191131.329097-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com> <20261203191131.329097-1-jeffxu@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 8 Dec 2026 15:11:01 -0800
X-Gm-Features: Aa3M54rfVO0mWUrlSnRprW3KC0qCsK2Vg0fBzCWBJxV3znL3p5bdPwnKkgTBaho
Message-ID: <CAPAsAGy_yvpv2+qZw6ezV4f95b-JdrcbW51=hHRe17+UBTOq5g@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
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
X-CRM114-CacheID: sfid-20261208_151104_660367_D5826AF9 
X-CRM114-Status: GOOD (  16.97  )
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

> On Tue, Dec 01, 2026 at 12:33:56PM -0600, Andrey Ryabinin wrote:
>> Jeff Xu <jeffxu@chromium.org> writes:
>>
>> > On an Armv9.2-A device (6.12 kernel, kasan.mode=sync), this reduces
>> > 32 MB /dev/dma_heap/system alloc+free latency by ~80% (~59% alloc, ~98%
>> > close) and improves an app-loading OpenGL benchmark by 15-23%.
>> >
>>
>> The changelog describes this as a performance change, however for at least the
>> HugeTLB allocated with GFP_HIGHUSER case this looks like a fix for a
>> false positive.
>>
>> Since the 25c17c4b55de ("hugetlb: arm64: add mte support") can be
>> mapped with PROT_MTE.
>> Anything that can be mapped with userspace tags shouldn't have
>> in-kernel KASAN tags,
>> otherwise it would lead to false positive.
>
> Good catch, I agree with you. I'll update the commit message in v3 to
> describe this PROT_MTE false positive fix (referencing 25c17c4b55de)
> alongside the DMA-BUF/GPU performance numbers.
>
> Should I also add Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> for stable backporting?
>

Yes please, add CC stable and add Fixes tag.

>> > Callers that access GFP_HIGHUSER pages through kmap_local_page() or
>> > page_address() (such as ramfs, pipe/FUSE buffers, kexec, and RDS) lose
>> > HW_TAGS checking on those pages. None of them store kernel structs
>> > there; this matches the trade-off already made for GFP_HIGHUSER_MOVABLE.
>>
>> I think the main reason GFP_HIGHUSER_MOVABLE skips KASAN tags today is that is
>> because userspace might use tags and has nothing to do with not storing kernel
>> structs there.
>
> Fair point. I'll reword the commit message in v3 so the PROT_MTE
> requirement is stated as the main reason, with the per-granule tagging
> overhead as the additional performance benefit.
>
> Thanks,
> Jeff


Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C02C606A321
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 18:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sv7Av/0M;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qd4R2LQo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:MIME-Version:References:In-Reply-To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=; b=sv7Av/0McQpUkyigIvYXYfkGGm
	22Z9SCdsO3j5a1GZ+0hJMhpT/a3b/ekojjJs35MWx+EPcxBV2vdRByKfYILTdSe6N/bC/xmm1SKN3
	mvTRTcftUCnfgvO8ykdVRw9l+oKUwTPPyrVEeqLErd9j7XSmbxjZ9iCBRhjxBupJMXAivckikiDw+
	VpbJ6vaQaObOInw5lWCIKk5H2h8azc2QHs5n1RB6jazcVL1OxAWcNwUeUxaDydp/VxYo19pQWN8Rv
	P7fV0cuVBndwhgF/1La67hDVbTM4cg2DOP6iPkYc/Zto2HU6031FhLoSmgPtLq8rVfamzHfi91caS
	Uec6LsGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBDt-00000008fab-3fZk;
	Mon, 14 Dec 2026 18:56:33 +0000
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBDq-00000008fXS-3Em3
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 18:56:32 +0000
Received: by mail-yw1-x112b.google.com with SMTP id 00721157ae682-8b2f7573eafso3119137b3.2
        for <kexec@lists.infradead.org>; Mon, 14 Dec 2026 10:56:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274589; cv=none;
        d=google.com; s=arc-20260327;
        b=fHjg1+i1JN7cMD0HuwQLGRkE0hVcAQ04N0o+kpoHAOdpU+1w/B3/fG5k5/FOZrUA70
         Uokdn1NwYG7QqLD/FUCe/AUIo6BY9E2HW/rGvCJI0uqZKztYP/OTHvxn5fk+R8MVhzZ+
         +G4hmPKQBLVooK7lJUa/bnAKRRUbVjy0eokmQxXCgUa8UHIHoZ6zpJVjnHF3WOBxi2RT
         Pl5KPKRWscrksD/+IXIXLNrdD0spm3c+aFtD14JfAzWalTCB2D15/1MC1Egeslj9YeV+
         Et6J4qCUXDUgaZcqGn+71iPe8Amm7jhNy3mze5iwInGKHPRc/P6eb1Vz78I61a9vTa53
         B3rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        fh=R8qVdMGDCvYsuH7qTefack+Jig6Ztt4rPcQlH+37bv8=;
        b=D1FD2B4SgUdR4LflFwbvTXwM/SRtTIttueKJ3/r9OdfmEiFC6siVWSQlWBthGZPnhI
         2nIMzkwRcpe3bFw/D6/jfZLr6Z2Ny461P4S6+N49ydIR6J7Rt/erM0dT3kgdzUkGZdho
         fkeGq838tZRf4nUEFaVFHvnQCgIVLNw4vNVxxKGfvsZllMa9A8C2Ux36sbT7pPSsT3AN
         7Ze2yqCEdXsnDqoqa6Ykg0DnSzX6Noiu9zFXcTYTeKFrDGz4MfUZuoETHcQMMBefcyk5
         m7gLHWHinHJBc3L0pQFteli/6BQ2rnXdHf+K0yh84KBtaIz02EcXUZ89Dqbq5/kI5P3D
         2voQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274589; x=1797879389; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        b=Qd4R2LQowUW4LfvVvXN0MabJ6luGUPk/vZEGG80IVdEoF7nSo08iyC0qhs0XVT4EiQ
         VJ4bfXOqd7AXJ5ZkIdx4AeDmqmS0wpiIxBcym5fvlsAlNMJNRwHd/ZuXsY1rurUTGo0b
         SNdSerLZY4x/0+gxU0KQV+xuJHfU9jKpzLtR7D51Djxf3IZGM+dNebB+OiuSz5E9S7px
         IcKs06ZBV9EXK//96cWGELMjOQPeRevJFkNda8n8GtA8+fwtMkyufrlQwyoful+iHcu0
         rihIYgMZj2hLpb+Bcbe5BKaCTgR3xUOqppzo0Pnopp+tEtaRm1cQoKaVfQWA7h3Q5ljC
         6BdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274589; x=1797879389;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        b=S0xA0t5PxDK7PhYEI1+0BCBbpLS/E2HUV/gRP6eOldVOVIR+mxFs0x90jDSDOM8a+F
         MkOaTjaWDpdzNoC9Ze038nSrO6oCRtL3sBZettxqqq2HmzP0EZmniF+8Q+W2TLptBjSN
         fGt0HjoFQqaKJ+h90/Gi2+KK09o7ic0GQUvL07Q1xs7L3l322Cp3jDyQQ40QYZIxQUb+
         We+hU0/LR+G/G3gCqPsZ4nHBfRr049MJfuTdttbKs3tZmpqAzSGQzgHApiamHE6a5seG
         wO1Cs3KVg4FOxqseoOH/X7SiMBk7enN7jnJVpJmZpsC14zHuiQi29F2glNnN7YNh5L7+
         BpAg==
X-Forwarded-Encrypted: i=1; AL+hErEGsqweU8a3E+0zxkMwnhJIX2P5k6bVNGhKgloIxIlWQ+yKlnPWFlUH7pI49VYiEFwYu6lzmw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEEtj1DeqPGto+l7ujFPnAf+oKFqHooMwf6NthYdBy9Ohvl6bes
	wSHoPK0C6dUWo9G2ePdTSujP9kn6llzof2NjfJ+g2yYG8hV9HHRpg6wZyPBAZ8KFioUA21qeLuA
	wKFLlL7f1N6l+s6DZueQ1VSe7z6Bsbuc=
X-Gm-Gg: AZFdTZdvSNqCVNTZ0pUjszmlRHx9xZUC7fFL8GFHDLkBprhU+bEp1kN9bNVUm7soGeV
	y8gna+rXzgxPdosJEdrI7I1MDV3xX7FXltznXsKHcb9RhnqJ+d6Fxk3VyKSeyIA5EhnkHIVZfZ8
	AzVrblEhitXYYNA9zm86N+6I8o2Yt751JhZ+m+0Yr5SAN74UEhtc1cRvjmu/eff21aLjyzS4dIr
	Q1wGarnzMLvtiXWu7nyUYhqGiX0pAYmhlyowDFeekkJ1SOSe0S5RdOqcnlTot2qhv+OSyX9Dkhw
	OkW1ZEDMqaw6Aovdg2jjEzgiD/IlKIp8DG7VhHhl8c6rN9bCp6Uz9Q9IQ7Z6ME/kkdCh9va0SsT
	CJX8huG+eoIUEAn5upIOnep3FlouzeyjpbVy3+G9nMwAnsqeu1LM5fLtUXw==
X-Received: by 2002:a05:690e:bc2:b0:67e:47eb:8f80 with SMTP id
 956f58d0204a3-6805e9607c9mr7487332d50.5.1797274589346; Mon, 14 Dec 2026
 10:56:29 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:56:28 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261211002027.1385448-3-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org> <20261211002027.1385448-3-jeffxu@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:56:28 -0800
X-Gm-Features: Aa3M54ottWS4ln7uNnKfaxbNYfScjK14xgZzL7w5X2EacduPwBbG7hHt0cdHwTg
Message-ID: <CAPAsAGxRY=DWhN4aNE_WVrO0N583VMd8QNFuNXgTkvZ9WQCbTw@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] mm/kasan/kunit: add page_alloc_skip_kasan test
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
X-CRM114-CacheID: sfid-20261214_105630_831419_1362145F 
X-CRM114-Status: UNSURE (   6.44  )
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

> Add a KUnit test (page_alloc_skip_kasan) to verify that multi-page
> allocations using __GFP_SKIP_KASAN (GFP_KERNEL | __GFP_SKIP_KASAN,
> GFP_HIGHUSER, and GFP_HIGHUSER_MOVABLE) under CONFIG_KASAN_HW_TAGS:
>
> 1. Reset page_kasan_tag() to KASAN_TAG_KERNEL (0xff) across all sub-pages,
>    and
> 2. Return a match-all (0xff) linear-map pointer from page_address().
>
> Tested on arm64 with CONFIG_KASAN_HW_TAGS under QEMU (virt,mte=on) with
> kasan.mode=sync, async and asymm.
>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>

Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>


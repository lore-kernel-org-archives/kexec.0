Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D5860A2604
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 19:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l/9zUCMN;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=l8OCQRbF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n3XsyWxBrC4QRIgRsjxK0mxa6iYV8x+WdpJHqHxwlJ4=; b=l/9zUCMNnRVYUK
	OEhgfuLF4Vq4o9NAnRkHqUdli9x4L9gfAicygqneCMOZwnOifQ//2OU6jZgMyDLKTJQIMnq0XeeTL
	BQfCizKOz94odoZPG1kZqWAOIuXFa8JBUetD+6xjOWQSXcdP4DsUt+Y7IugzHHxi6pv/fQVUhmENE
	QDw09AQrsLoEKDeBGUnFoWz/MMOBUDvczJ5+qSUBjx82N8MBHyZ+0bataohpX8L/LrjFoz8ZJ0Ktn
	YZnJf8aQCW6mpE9Hi8s2gFi3/xvlFZxQAinjxmGHTFOw7Jh5LtTgSERlCwcgCkima0tm0/0Uk+o1V
	8MNEFkdYDuYxj2zr2EAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCDo-0000000FiA2-4BrJ;
	Thu, 03 Dec 2026 19:12:01 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCDU-0000000Fi3f-2Gja
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 19:11:59 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b541ca85easo18892a91.3
        for <kexec@lists.infradead.org>; Thu, 03 Dec 2026 11:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796325099; x=1796929899; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3XsyWxBrC4QRIgRsjxK0mxa6iYV8x+WdpJHqHxwlJ4=;
        b=l8OCQRbFGoDBLUR6bqeL6QSa4Z20SpUdJt4kXscGRLqHh8aWJ3Vw4L+PsdU3kV8jm5
         NBjLQyqFakmkmd34kKAls5xXKmxIlaH94c9bxj+Dcv5cOe0J9/B9AmzO2F87EFk8dWHW
         +kkQWoI02wo5PExbzMpaN2a491aKenXrcNxyY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325099; x=1796929899;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n3XsyWxBrC4QRIgRsjxK0mxa6iYV8x+WdpJHqHxwlJ4=;
        b=o7+sHmUNnvBizzRBw9Pv5rbDduEgSg3XcCAQAOxw6MjYmUxiFYwogxZTGtT9yqlGpS
         j/KkW4rq1hpLKRgY86q3YieIGHXL6aJdLaWwK1v/l+tWM07dym+ag5KQ66dEjDzGWalA
         iw4mU/pEQ0L03wWHzSyxJmsZpIwZQAeN00iD8WGeYWdZVpvR0fJ3Tpt1sKeAm5qSZiYR
         hC/KJC2gOhpS0nqWIUGAkV1cvz3FfGSUZTf+q3IL8in5P5hfeOVrEySHkIufFgdLgwf9
         /LpVWra2jL973akNA+HWUuFkIm/svQvBQe+gzqfE0N86r9G6BdIS0IUP1Z6Lwp+k9bSJ
         7w0A==
X-Forwarded-Encrypted: i=1; AL+hErHKqLNRzd3FVNIDsVnbAUYKifWZU2oPYtPamcuO9wZMZQcWjcgVItS2ZacrpbMuSLYs8lvLAQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9AhFqQVmiHXw0F6WxDwNlDf2xq157pynhby7qQJQnpT82y0N96
	4xDhO1kJZOLTxJOmRD7Ssrzr4SC9YYsmBo4ZIQedkLt+ZzFMoiZ1R9WdQaUK/pyhog==
X-Gm-Gg: AZFdTZcEEYOXoEurvKVmOayNvqcJCpC75iTMJyDs0xr1NDbp6Tb18TW06OomHInzquV
	shAnPuFfb18I8lwAoZ+GcB85UwR15PllqDFUYI6GLSJsKLxs19jsWoqpeqC5mAOynCE4BW9WS6s
	C7naNAtGIsCtwXGVBvJ3d9JZdSojSbmrF+2o6FDaXOW2s125sWdVd0ndSqbHKO89ktYzFt4a+X7
	CJSvaZouZBuqTJTiN3Is0V6UOs7zpxLaOBle6aqGVzCWtXi6qz8QFBwQZT8UgmCWDUeH1OBAX2G
	63MiZit2IchCchZ1rEJw7djyZwSbRCA+0daweoQSQ82GnGPG/cYp54TWqqWiPNSKGbxhbt5nOPz
	2a/bqpoH/acfp2h+kesVI3Q8VKnBrlUoyx1Do1EPC3tjMAB4Iu0DOZs14vgjwFjQp4hgWnWPAPQ
	BH6tCAkoTHlPa9x40/HR9fYmtJB/P8L9HL8QbpOuQGCPyxOS5woUeiYlQG25yRxCszf5dTmSyaN
	2pybcWeIei6L3Ss/LbxEFPOStTPtq9UA1kklVPG/REj9EkNSd4ZUaRCI54fAUkwV9uUjb+Al7jT
	R9x0lrP1/uP8CRv28bAgAlC633Bo02Kgs9OBUFsdWdmMiVWXTSI9/1FZ2UdPHgs0S+5GTg==
X-Received: by 2002:a17:90a:dfc7:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b5ce128adcmr4517988a91.2.1796325098852;
        Thu, 03 Dec 2026 11:11:38 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b44b73b2b3sm34571305a91.2.2026.12.03.11.11.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:11:37 -0800 (PST)
From: Jeff Xu <jeffxu@chromium.org>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Jeff Xu <jeffxu@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Marco Elver <elver@google.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chia-I Wu <olvaffe@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Ian Rickards <ian.rickards@arm.com>,
	Jann Horn <jannh@google.com>,
	Jeff Vander Stoep <jeffv@google.com>,
	Jeff Xu <jeffxu@google.com>,
	Kees Cook <kees@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Collingbourne <peter@pcc.me.uk>,
	=?UTF-8?q?Pierre-Cl=C3=A9ment=20Tosi?= <ptosi@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Tomasz Figa <tfiga@chromium.org>,
	Will Deacon <will@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Allison Henderson <achender@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-mm@kvack.org,
	kasan-dev@googlegroups.com,
	linux-arm-kernel@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	kexec@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	rds-devel@oss.oracle.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
Date: Thu,  3 Dec 2026 11:11:31 -0800
Message-ID: <20261203191131.329097-1-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org> <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_111140_625964_2E76FC42 
X-CRM114-Status: GOOD (  19.16  )
X-Spam-Score: -2.3 (--)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 12:33:56PM -0600, Andrey Ryabinin wrote:
> Jeff Xu <jeffxu@chromium.org> writes:
>
> > On an Armv9.2-A device (6.12 kernel, kasan.mode=sync), this reduces
> > 32 MB /dev/dma_heap/system alloc+free latency by ~80% (~59% alloc, ~98%
> > close) and improves an app-loading OpenGL benchmark by 15-23%.
> >
>
> The changelog describes this as a performance change, however for at least the
> HugeTLB allocated with GFP_HIGHUSER case this looks like a fix for a
> false positive.
>
> Since the 25c17c4b55de ("hugetlb: arm64: add mte support") can be
> mapped with PROT_MTE.
> Anything that can be mapped with userspace tags shouldn't have
> in-kernel KASAN tags,
> otherwise it would lead to false positive.

Good catch, I agree with you. I'll update the commit message in v3 to
describe this PROT_MTE false positive fix (referencing 25c17c4b55de)
alongside the DMA-BUF/GPU performance numbers.

Should I also add Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
for stable backporting?

> > Callers that access GFP_HIGHUSER pages through kmap_local_page() or
> > page_address() (such as ramfs, pipe/FUSE buffers, kexec, and RDS) lose
> > HW_TAGS checking on those pages. None of them store kernel structs
> > there; this matches the trade-off already made for GFP_HIGHUSER_MOVABLE.
>
> I think the main reason GFP_HIGHUSER_MOVABLE skips KASAN tags today is that is
> because userspace might use tags and has nothing to do with not storing kernel
> structs there.

Fair point. I'll reword the commit message in v3 so the PROT_MTE
requirement is stated as the main reason, with the per-granule tagging
overhead as the additional performance benefit.

Thanks,
Jeff


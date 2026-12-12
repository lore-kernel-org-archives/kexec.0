Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C0F606A32F
	for <kexec@archiver.kernel.org>; Sat, 12 Dec 2026 00:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BXy9+WHM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POEhOZOz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+wJDiRSwqlL5GlqCnvn+yIud7jI+6jceTDpKVwdSUpY=; b=BXy9+WHMqmd5QR
	XhYUCcKJEXfJRs0trTlvic/PuN8Sgg1vzwNgKG7DpLhrxDRgIUCrTVXwA11dcv2QX5/eBIw9IcEgF
	u4/XB529MxMlYnIdifZDOeAA8YAMG6lKmXmLuQQ73WeA/OUVv5zYCbtrBwjRmrjZZghJYsZ48j6pJ
	Kut+S/ez7H906W3vvP7fjnPeIF2ZouzrNSbcMVkFPN5FHZ/UE4menEKifGQBvSo9F1FcXS+Z85zNn
	R/WF67ZtcprBfejBqoCzuhMj4cN06uVSwpF0rzjaEaMxe8x5lt+CWwm0zS8EJQxWXP8H9ffC1L7tH
	OXOicKISoqStTjS7gWxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcArC-00000002F2L-3mBd;
	Sat, 12 Dec 2026 00:20:58 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcArC-00000002F2C-1Juw
	for kexec@lists.infradead.org;
	Sat, 12 Dec 2026 00:20:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 58679618C4;
	Sat, 12 Dec 2026 00:20:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E13C1F01562;
	Sat, 12 Dec 2026 00:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797034857;
	bh=+wJDiRSwqlL5GlqCnvn+yIud7jI+6jceTDpKVwdSUpY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=POEhOZOzBFUW5lq/rsdMl102tB5uksW3zw0UPiazL7BpS8d8+pWxCjJ8HN/mLyS2V
	 FIES9K5GgMMDE3Asp8nawt2sGqtB8YRMEMGtVpBfZudPQYax1mdwAcrU3hLdaltytZ
	 rnVoCqXEsCgtHjOROMLeNKG3gEfKSDYno5dTX08lVf41bn3ygnMt4FeZt5rkKRJLQ4
	 4zBHhxk9Z6ShIEJmHr199VxnZTElOLtzgubCpO3qW/d6yLC2vWlFHwvN2e1vztj0o/
	 MaGBDZ6leHkzlwGVv1vWqgbduGA3YYv/ek2vgE7fm2vDg/Sg1oPmnDPzS3pA65IjfR
	 1/n7dp70i6YYA==
Message-ID: <sashiko-outbox-264782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] mm/kasan/kunit: add page_alloc_skip_kasan test
To: "Jeff Xu" <jeffxu@chromium.org>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>
Cc: "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Alexander Potapenko" <glider@google.com>, "Andrey
 Konovalov" <andreyknvl@gmail.com>, "Dmitry Vyukov" <dvyukov@google.com>, "Vincenzo
 Frascino" <vincenzo.frascino@arm.com>, "Marco Elver" <elver@google.com>, "Boris
 Brezillon" <boris.brezillon@collabora.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Chia-I
 Wu" <olvaffe@gmail.com>, "Dev Jain" <dev.jain@arm.com>, "Ian Rickards" <ian.rickards@arm.com>, "Jann
 Horn" <jannh@google.com>, "Jeff Vander Stoep" <jeffv@google.com>, "Jeff Xu" <jeffxu@google.com>, "Kees
 Cook" <kees@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Peter
 Collingbourne" <peter@pcc.me.uk>, =?utf-8?b?UGllcnJlLUNsw6ltZW50IFRvc2k=?= <ptosi@google.com>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Tomasz Figa" <tfiga@chromium.org>, "Will
 Deacon" <will@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian
 Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>, "Miklos Szeredi" <miklos@szeredi.hu>, "Baoquan
 He" <baoquan.he@linux.dev>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Allison Henderson" <achender@kernel.org>, "David
 S . Miller" <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Simon
 Horman" <horms@kernel.org>, linux-mm@kvack.org, kasan-dev@googlegroups.com, kexec@lists.infradead.org, linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com
In-Reply-To: <20261211002027.1385448-3-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org>
 <20261211002027.1385448-3-jeffxu@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 00:20:53 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/kasan: page_alloc_skip_kasan_helper() does not prime
  non-kernel page tags
--

commit 3bbb94d3e38a5c8e6c9c44161e4d735495f683b1
Author: Jeff Xu <jeffxu@chromium.org>

mm/kasan/kunit: add page_alloc_skip_kasan test

This commit adds a KUnit test under CONFIG_KASAN_HW_TAGS to verify that
multi-page allocations with __GFP_SKIP_KASAN reset page_kasan_tag() and
page_address() tags to KASAN_TAG_KERNEL across all sub-pages.

> diff --git a/mm/kasan/kasan_test_c.c b/mm/kasan/kasan_test_c.c
> index f34163e19bd68..7a19e8b825876 100644
> --- a/mm/kasan/kasan_test_c.c
> +++ b/mm/kasan/kasan_test_c.c
> @@ -380,6 +380,44 @@ static void page_alloc_uaf(struct kunit *test)
>  	KUNIT_EXPECT_KASAN_FAIL_READ(test, ((volatile char *)ptr)[0]);
>  }
> =20
> +static void page_alloc_skip_kasan_helper(struct kunit *test, gfp_t gfp)
> +{
> +	/*
> +	 * Allocate multiple pages (order > 0) so we verify tag resets on
> +	 * sub-pages as well as the head page.
> +	 */
> +	const unsigned int order =3D 2;
> +	struct page *pages;
> +	int i;
> +
> +	pages =3D alloc_pages(gfp, order);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, pages);
> +
> +	for (i =3D 0; i < (1 << order); i++) {
> +		/*
> +		 * __GFP_SKIP_KASAN allocations must carry the match-all tag
> +		 * in page->flags, and so in page_address(), not a random tag.
> +		 */
> +		KUNIT_EXPECT_EQ(test, page_kasan_tag(pages + i), (u8)KASAN_TAG_KERNEL);
> +		KUNIT_EXPECT_EQ(test, (u8)get_tag(page_address(pages + i)), (u8)KASAN_=
TAG_KERNEL);
> +	}
> +
> +	__free_pages(pages, order);
> +}
> +
> +static void page_alloc_skip_kasan(struct kunit *test)
> +{
> +	/*
> +	 * On non-MTE hardware or with kasan=3Doff, kasan_suite_init() aborts
> +	 * the suite before any test runs because kasan_enabled() is false.
> +	 */
> +	KASAN_TEST_NEEDS_CONFIG_ON(test, CONFIG_KASAN_HW_TAGS);
> +
> +	page_alloc_skip_kasan_helper(test, GFP_KERNEL | __GFP_SKIP_KASAN);
> +	page_alloc_skip_kasan_helper(test, GFP_HIGHUSER);
> +	page_alloc_skip_kasan_helper(test, GFP_HIGHUSER_MOVABLE);
> +}

[Severity: Low]
Does page_alloc_skip_kasan_helper() reliably test tag resets on sub-pages
when the allocated pages have not been primed with a non-kernel tag first?

Newly initialized pages already report KASAN_TAG_KERNEL from
page_kasan_tag().  In addition, the first helper call frees an already-0xff
order-2 block onto the per-CPU list, which the GFP_HIGHUSER call tends to
reuse immediately.

If post_alloc_hook() stopped resetting tags on sub-pages, this test could
still pass on fresh or already-reset pages.  Allocating and freeing an
order-2 block without __GFP_SKIP_KASAN for the matching migratetype first
would ensure the pages carry a non-kernel tag before the reset is tested.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211002027.1385=
448-1-jeffxu@chromium.org?part=3D2


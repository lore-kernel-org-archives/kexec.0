Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFEB606A32E
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 00:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WoAObNSv;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ZjTDjwYV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XC86t6QIv+YhQB5tWPYTyZc/a8QGwOyuyvposE07fXY=; b=WoAObNSv/i+2y6
	akJ3jtFfBPKpmyekTSPm+RPkd8IAF7kljuVMYWlP4ZBG9uh1JX0Bqtrqx/8dIhiHfMwvSw03WBnfJ
	s/a2sGliOk3bTq/qtAoiVaPFEaLR+lC23lZ9gN9bGrIZRJRjgeVkxC1J6MXsAyv4aDzHviiyy4WBp
	fQf33JZhh5jwKFNhBj/lKP+os5gNUG8qkQw5tZIdz3wtkc/NoDd/IlDAz4fbOiqrQT6MmI7U1sFJX
	Dpx2IvYdB8zqcwXoLw8tV8TrSpV1cVF42AKqHPmKLEfdk9wXdqe368HTHVHM00Fp/9QwyJdRg/fH/
	SuybkjWMcQ+iVBfGxppg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xboNN-0000000GulV-3IhK;
	Fri, 11 Dec 2026 00:20:41 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xboNL-0000000GujH-0Jqy
	for kexec@lists.infradead.org;
	Fri, 11 Dec 2026 00:20:40 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f07de402dfso550825ad.3
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 16:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796948438; x=1797553238; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XC86t6QIv+YhQB5tWPYTyZc/a8QGwOyuyvposE07fXY=;
        b=ZjTDjwYViktDFpFX9Y0Mi314c9rqqCzNwmPgdd5yWXAg2kE5B4yE9fKfbRdbd9Pxkz
         i230dxid2v3Cy9RsBD5tMDOGafKYJkUJ1VtG9BxTbGUvI272yeWyzZ7X2vEHmUqTHlf3
         KsziCUfdR9XDygSTubHhcJTz2+UHvS6hUPLc0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948438; x=1797553238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XC86t6QIv+YhQB5tWPYTyZc/a8QGwOyuyvposE07fXY=;
        b=y6TaoP+i3hYZegfgc75v7ZNB5CKocvoGG072H5dJ9/3M0nfwEAdvkCF/EvEcmmb25X
         Y+5WNql8J2/3rIMqOEn+vecWg/bDpwAVBp9W1G+J2WqSEEJHlBQM3ChzUyMTuSvYskR6
         Ekw/v927Gjx/jtMjnWkN8KZ51+q3s0HG4Rve3ASOwsbiLlP+T/D3A81jvZ/wkHzEU9SP
         PDpBhqC3l3C3YHBOstHBkm7g/lw77FO+aXWaAK+RYTB2CpPFXA1vtIEyw2X25lzGMgfg
         3KtKqliyJQOtXzyF1nAIhRhVWQIy8p4fB3c8QK87s8L+f/YqreIXN1yg7SC2heyEPQPK
         Dhjw==
X-Forwarded-Encrypted: i=1; AL+hErFxWLjNzq2BiAzCHTxh+Gz0MLVuPcgF61WFgVX6Vgvj7KL8CRK681/55fXJw4uD+b60DGPikw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEPIcED6hOkUTwZ46vS4U28u6tS2tkF0+PYbKjbw4Jgz19AvYey
	PAZp1MNlx0xCCxPpjaMgWXsEGw59YxDplED+sZg/o3ZIoLJGEV570Tkzok023sqSL/wC6dwd81c
	e2wCXag==
X-Gm-Gg: AZFdTZfelz3aHyriVoL6Nj5qh6OY0zIhsLHYjOpeLx7g1SlGQzVnheZE9Z9oW0J4Ggv
	DNCNoSlvXXAdn1l3oCtx8zvDzV8C+fc84GhAhQFnVV0/wHwhP0ZPMRAkB2J62fi/1V8QZWunYQZ
	ePdvuTNBAj9YUpm2i/Ngi2zMqxHc/DKz6X78ujrkL/fxJVYlXv9svzlDkraBq9E36LPfcMB1ntV
	kk93ZPzQfCgHTopX+s0VC4R4r7jm6/hDAexm3T2W3qpBLd+/Bd9rG1pxL34EwWv9pKic06VeQb1
	NxOCO0yppkGM4y9ybh8gmXFDvAdPllgzM2xn55w8h3tpPu7wlrTgiqLl8d/PTUpCbOTJYwZ6rmo
	a9g1mVolizp/IPmrZlJR7UNQZhbkPpT8Aiz+QcTyFu/AjJ8VlahmCN0xeUqIMm4gCrhtDDXeq16
	J/Z7BtmJWPbCQVxVtCWfWlWaBfcRmDwnXDWK1Kzx2n0dCgn+b1jwO201fZy0MhwAxOm51C75/wB
	mw3MbhvZ9JlmsGxrMUWr7j+QfvJfTu5wtOko0vNBu3mUN/RARxtNAxSRRiuGv/ST2IdAqWCGH92
	/vnqfMRvYYEClt15bVEw8ZJR2gMACAUQbeJm8PwsBW25HCyTOYN9L6bifjt14YcNiHX4jA==
X-Received: by 2002:a17:90b:5244:b0:3b5:29e:11bc with SMTP id 98e67ed59e1d1-3b8ba9d72afmr1035928a91.6.1796948438163;
        Thu, 10 Dec 2026 16:20:38 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bf05aa10sm345246a91.10.2026.12.10.16.20.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:20:37 -0800 (PST)
From: Jeff Xu <jeffxu@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Jeff Xu <jeffxu@chromium.org>,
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
Subject: [PATCH v3 2/2] mm/kasan/kunit: add page_alloc_skip_kasan test
Date: Thu, 10 Dec 2026 16:20:27 -0800
Message-ID: <20261211002027.1385448-3-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211002027.1385448-1-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_162039_137057_8C4A2AA3 
X-CRM114-Status: GOOD (  14.82  )
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a KUnit test (page_alloc_skip_kasan) to verify that multi-page
allocations using __GFP_SKIP_KASAN (GFP_KERNEL | __GFP_SKIP_KASAN,
GFP_HIGHUSER, and GFP_HIGHUSER_MOVABLE) under CONFIG_KASAN_HW_TAGS:

1. Reset page_kasan_tag() to KASAN_TAG_KERNEL (0xff) across all sub-pages,
   and
2. Return a match-all (0xff) linear-map pointer from page_address().

Tested on arm64 with CONFIG_KASAN_HW_TAGS under QEMU (virt,mte=on) with
kasan.mode=sync, async and asymm.

Signed-off-by: Jeff Xu <jeffxu@chromium.org>
---
 mm/kasan/kasan_test_c.c | 39 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/mm/kasan/kasan_test_c.c b/mm/kasan/kasan_test_c.c
index f34163e19bd6..7a19e8b82587 100644
--- a/mm/kasan/kasan_test_c.c
+++ b/mm/kasan/kasan_test_c.c
@@ -380,6 +380,44 @@ static void page_alloc_uaf(struct kunit *test)
 	KUNIT_EXPECT_KASAN_FAIL_READ(test, ((volatile char *)ptr)[0]);
 }
 
+static void page_alloc_skip_kasan_helper(struct kunit *test, gfp_t gfp)
+{
+	/*
+	 * Allocate multiple pages (order > 0) so we verify tag resets on
+	 * sub-pages as well as the head page.
+	 */
+	const unsigned int order = 2;
+	struct page *pages;
+	int i;
+
+	pages = alloc_pages(gfp, order);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, pages);
+
+	for (i = 0; i < (1 << order); i++) {
+		/*
+		 * __GFP_SKIP_KASAN allocations must carry the match-all tag
+		 * in page->flags, and so in page_address(), not a random tag.
+		 */
+		KUNIT_EXPECT_EQ(test, page_kasan_tag(pages + i), (u8)KASAN_TAG_KERNEL);
+		KUNIT_EXPECT_EQ(test, (u8)get_tag(page_address(pages + i)), (u8)KASAN_TAG_KERNEL);
+	}
+
+	__free_pages(pages, order);
+}
+
+static void page_alloc_skip_kasan(struct kunit *test)
+{
+	/*
+	 * On non-MTE hardware or with kasan=off, kasan_suite_init() aborts
+	 * the suite before any test runs because kasan_enabled() is false.
+	 */
+	KASAN_TEST_NEEDS_CONFIG_ON(test, CONFIG_KASAN_HW_TAGS);
+
+	page_alloc_skip_kasan_helper(test, GFP_KERNEL | __GFP_SKIP_KASAN);
+	page_alloc_skip_kasan_helper(test, GFP_HIGHUSER);
+	page_alloc_skip_kasan_helper(test, GFP_HIGHUSER_MOVABLE);
+}
+
 static void krealloc_more_oob_helper(struct kunit *test,
 					size_t size1, size_t size2)
 {
@@ -2369,6 +2407,7 @@ static struct kunit_case kasan_kunit_test_cases[] = {
 	KUNIT_CASE(kmalloc_large_invalid_free),
 	KUNIT_CASE(page_alloc_oob_right),
 	KUNIT_CASE(page_alloc_uaf),
+	KUNIT_CASE(page_alloc_skip_kasan),
 	KUNIT_CASE(krealloc_more_oob),
 	KUNIT_CASE(krealloc_less_oob),
 	KUNIT_CASE(krealloc_large_more_oob),
-- 
2.56.1.987.g2ec0ab4260-goog



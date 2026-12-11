Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9454C606A68F
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 00:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P9u+2tuF;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gLesZTGy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7kFn8BmdR3l37HbvdvWvbt8fDz4pT5FIcgANP4T7B6Y=; b=P9u+2tuFr1q+tECBVRFg5Ey6+t
	xUiEafnfjnZAmxA3JwWavq08YzKRqDeWa4E/q/nUgRH20/Pa5PNGzhfvg45i3DjySMCWzq3ZJvl0Q
	DD131Ljln5Tcp1G99rjQxxSDCvdBZXpFT+vntJ7XUyuRccOTyoHW5fJefsUlX3XP/12MwdwmvpwH0
	oZlDAq5w6I6lfXYLIwQNH/KQkzldY9WZaxXLs4mN5T6F4GKI3jaTbso30VQ2HihDNIEfN4DeuTdUl
	ODHuKNBUUok2Zf16ynS5uC5kN/qaMuGUaKVjkMiIJvqVPGf3C8Q/OCKtHubDZDTTn85/mSPFEMIhE
	aTRBVMHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xboNJ-0000000Guif-0lfp;
	Fri, 11 Dec 2026 00:20:37 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xboNG-0000000GuhT-09fa
	for kexec@lists.infradead.org;
	Fri, 11 Dec 2026 00:20:35 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b5f0fe6f68so30087a91.2
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 16:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796948433; x=1797553233; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7kFn8BmdR3l37HbvdvWvbt8fDz4pT5FIcgANP4T7B6Y=;
        b=gLesZTGy46Wb6p0imduZCeY+W08lmjlPawFralGV8+Mo6VKQcL2ZB7sQzIfp3/bsrc
         UBzhhQUaYzZsM/pix/6Efuqd1JT0H5McRKGO/4B0JzO9QEfJpuYRK8EnhaICBPyq4Nmg
         NcRxcDbiXgqkv+99v4DukKBiEwH01vKFxBkao=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948433; x=1797553233;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7kFn8BmdR3l37HbvdvWvbt8fDz4pT5FIcgANP4T7B6Y=;
        b=aABbxF/E/MuETmChfCi87QBhnFUodlBPALm/Meg5xmUi8Y/XfLwIi3Jk0UyerfLTYt
         AQoiOoe+ynbe97EbnhmkYAi/s9dq21/0xexDDGo4S5IIzqUJfrihvA+bYC0D4Jyje40T
         xMh57jsrQf8hYtN57tC8aWwJw5V6TqGLjbuq6qJgEiJXnaMsv1+nohbDD6teBKjfPO7D
         PdrDXLnSCPTOmagwMIfDG9LSz6uAkrfYRGPdpo124HwiKAz7yQ3P/oV18WFgIbxSfJoO
         Y81FRVEdVpK316nE/bqkqdVPQp3OEomly4rkw1MXaqEaTOgsRHJQsCfDmNC7oXbmixMw
         qKBA==
X-Forwarded-Encrypted: i=1; AL+hErHtWow26OmWKtG4FcHkRfkiXNw8+gYS6e5HSjcEedm80AQ38iBgSWbPATbQYuXlonATNJWGzQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHezyDin7zcTgDkk8j97B20Vxsg6Km33zk6m1KwmXo2zf8JHxoi
	mZQE0EG7gEhjvKmtf0u+tyJKZyElIvwisQKFLFv2Caspa2ohPmvnlKwx3j9/YYdgXA==
X-Gm-Gg: AZFdTZeCg8VHxOYnndVXbD0ZvDWOeMmMPVXUbjZq9LRSVrO4x8eiUfslS4L7XJWq0IM
	dhbkyM5fDaMbKwh/VdS69lQYb6LfmaUsJEXG1Xih6Z0Xl3jKtkE89eSNsnjHZz41MClyPI8vBBA
	IGIcArhDMZ26WVPf/8KHZjADtp1k5HZSCDZdvVcKggITcTf6qKFcep+TQ8OtwEN67FoTrTlGtlK
	bV85khgzQhWY5iXxIV7faTUNIAJy9WPvB6wJ27BhoYvUjXIaXWxMwk+jic7A+Zdpx+YVA8fXQ5+
	2WS7VJ3EGpD8mBZU2V/zubQZvJ4SSxkZrwoQf02ejAi3LdBy+sxSiJKdoYmKbodMi8CH0XudNnO
	3Cf0cQTtxQeHsf1pQ92iiEy9ORr/igWOdVQ93OEiwGUOgO83kAEWuXjCv3QadVLpoT4QEYm4Iwh
	rwk1SAImcaKDFHKe00exynYaOhciLhv4VLbbKyiQ6gepP7s/8CRZ7XMmzkk/5RPDdx+UoDl6aPv
	BE0v+FI4CAiRM7IHYjBmpAsWDWnpd2nI9qyIzFdLJYXr7N/1DTh75nYtg/iBdI+0dVY6V5Hipcb
	acg1WMx4Jlln/WWmo0s/x94M5Pbo1RUyETqidpJ1hOaUDhq6PQfhYGGfvlhe3bMWcnpkag==
X-Received: by 2002:a17:90a:c2ce:b0:3ab:a188:b898 with SMTP id 98e67ed59e1d1-3b8bd529243mr680206a91.2.1796948432614;
        Thu, 10 Dec 2026 16:20:32 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bf0e7c80sm356398a91.0.2026.12.10.16.20.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:20:31 -0800 (PST)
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
Subject: [PATCH v3 0/2] mm: kasan: skip KASAN for GFP_HIGHUSER
Date: Thu, 10 Dec 2026 16:20:25 -0800
Message-ID: <20261211002027.1385448-1-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_162034_121780_463B2942 
X-CRM114-Status: GOOD (  11.86  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

This series moves __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to
GFP_HIGHUSER (patch 1) and adds a KUnit test for it (patch 2).

Under CONFIG_KASAN_HW_TAGS, pages that userspace can map with PROT_MTE
must not carry an in-kernel KASAN tag. Moving __GFP_SKIP_KASAN to
GFP_HIGHUSER fixes PROT_MTE tag-mismatch false positives on non-movable
HugeTLB pages and GFP_HIGHUSER shmem mappings (such as
drm_gem_shmem_helper / panthor [1, 2]; the general swap-in readahead
issue for other gfp masks remains separate). It also avoids per-granule
tagging on large non-movable buffers like DMA-BUF and GPU/DRM memory.

Changes since v2 [4]:
- Patch 1 (David Hildenbrand, Andrey Ryabinin):
  - Added a comment above GFP_HIGHUSER covering the PROT_MTE requirement
    and the HW_TAGS security impact.
  - Reframed the commit message around the PROT_MTE false positive fix
    while keeping the DMA-BUF/OpenGL performance numbers.
  - Added Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support") and
    Cc: stable@vger.kernel.org.
  - Kept Ryan Roberts's Reviewed-by tag (no code change since v2).
- Patch 2 (David Hildenbrand):
  - Made order "const unsigned int order = 2;" with a brief comment,
    changed "1UL << order" to "1 << order", and put KUNIT_EXPECT_EQ() on
    one line.
  - Removed the redundant hardware match-all check (already covered by
    match_all_ptr_tag()) and the now-unused local ptr variable.
  - Added a comment noting that non-MTE hardware and kasan=off already
    abort in kasan_suite_init().
  - Dropped Ryan Roberts's Reviewed-by tag since the test body changed.
- Rebased onto mm-unstable (bdfd83064546).

Changes since v1 [3]:
- Dropped GFP_HIGHUSER_KASAN, caller conversions, and the extra KUnit
  test (2 patches instead of 7) (David Hildenbrand, Tomasz Figa).
- Tightened patch 1's commit message and moved AI tooling disclosure to
  the cover letter (Lorenzo Stoakes).

Testing (QEMU virt,mte=on; KUnit tests were not run on real hardware):
- arm64 CONFIG_KASAN_HW_TAGS: page_alloc_skip_kasan passed 9/9 across
  kasan.mode=sync, async, and asymm; failed 3/3 as expected with patch 1
  reverted (next test still passed).
- arm64 CONFIG_KASAN_HW_TAGS with mte=off and kasan=off:
  kasan_suite_init() aborted before running any test case.
- W=1 builds passed with 0 warnings across arm64 (HW_TAGS, generic,
  SW_TAGS, no KASAN) and x86_64 (generic, no KASAN).

Tooling: an AI coding assistant was used under the author's direction to
audit GFP_HIGHUSER callers, draft the KUnit test helper and changelog
revisions, and run the QEMU/KUnit build and test matrix.

Link: https://lore.kernel.org/r/20260519-panthor-kasan-v2-1-b7384458f076@gmail.com/ [1]
Link: https://lore.kernel.org/r/20260521105148.5497c281@fedora/ [2]
Link: https://lore.kernel.org/all/20261116230627.3537051-1-jeffxu@chromium.org/ [3]
Link: https://lore.kernel.org/all/20261123033111.2349160-1-jeffxu@chromium.org/ [4]

Jeff Xu (2):
  mm: kasan: skip KASAN for GFP_HIGHUSER
  mm/kasan/kunit: add page_alloc_skip_kasan test

 include/linux/gfp_types.h | 19 +++++++++++++++++--
 mm/kasan/kasan_test_c.c   | 39 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 56 insertions(+), 2 deletions(-)

base-commit: bdfd830645466a1dce3e4e628132e6d3476bda08
-- 
2.56.1.750.gf70dc682cf-goog


Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D58606A335
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 12:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yEWSnYYH;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=EeZ5fSCO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=syCw66TRWGjhx8S6eplwqzU7OMVJZDY2EqKcHH7GdnA=; b=yEWSnYYHEaoLlSLHjuM2aAh+5g
	sRnoXBvqm66bczmpvzS/kulrmUckNrEJs0zDRGo+bnrq+PidDohhGDrAgzPcK9sfasbxlLjHtBSqU
	7kwmigseqNC0coB+AZvCXLbAUseIUJCtDTb8ElV8c2ZzZqkxHAHkqK2yXQKzqXZdCPivpCE8WSAAt
	zODAQxQxwWxLdmCrvvCB+aNTV8uXVpFLhy0S94kOnJ5iRzNzyYwyszbsplsfBP2ls+oJKzwyowgfo
	NiCSKDAbO8ozFkGrG8jChQ0Xir1jip1w3k1vv/lDzuyQj70pyeMJHYTFkQDnTuiZDvgx7/cSKvz1G
	ji5mQ56g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdAZ-0000000EyHq-2EhN;
	Thu, 10 Dec 2026 12:22:43 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdAW-0000000EyGx-3Hl8
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 12:22:42 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so5802415e9.1
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 04:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796905359; x=1797510159; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=syCw66TRWGjhx8S6eplwqzU7OMVJZDY2EqKcHH7GdnA=;
        b=EeZ5fSCO8Jj4ZjyW343VgwzTf6+rmnFCsY35zv9KLwAR376AZm88v+6PBAXo/4e9Tl
         /0xSXmz1sSjAXgE2L3GIL1oTKy5KLxd7BDiHYf4Zv3y0yRv9zRwLaqt1gRaPBOguoXMh
         xpd2k+FbWGn6Pq3/ccL+0eqAlczfFsoU7XiHru39XclGdGvkyWpxuF8Jf1142ODTJbjY
         aPUv4fDSyAWC8r/O7IOM0KNDI7NN5w2QGvb+HY5RcLPbejHt90KAysK/5NjqdDwfuIxR
         g8wqqWRO3QNVBjB/7E96iu3EuuQNMvj3f4k98hNMGENxK8uff+rpMpEmZK/Q7ZXAhb7Q
         Udkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905359; x=1797510159;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=syCw66TRWGjhx8S6eplwqzU7OMVJZDY2EqKcHH7GdnA=;
        b=ySGd1s/w2tgpk51vJ+uXlN3yVN0xQtW8TDVL8+IDkXJOC7a2By9c7u4NuT0V9x2RJ+
         hsqRN4qHSwl4dDj60trgZ3Ce5SKVIwJea5Fcf2QzhMRKQbhNiaXHzk6Kp3mRUEPKNFzP
         tFlZwSdCrcpUh/HrpLwG0EBHeinlvkci0EOskjgZ5YJ1ZHTmWDFlMQKWQK/BPR2zW6QO
         n1BGcPOgKBWSLZkQKvhf5092vEAgp/LjA3iARww10GyP/+m0pToPMnxinAx8IycVAg93
         eh5c5qTwpL5UatQEpW9uatSbnQJrXwIv8G5saryRW+Gjtp6wpvPI454z3BoKcR7xCtVU
         GesQ==
X-Forwarded-Encrypted: i=1; AL+hErGHY2pV4D/fRiirVTJAc0n5qZtGq93IrsxApfvhK0HRGpaLgonq1fN7VEJxT4tJVj8Et3m4Pw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/Y5lJo5qMLvWsAVRxpcVcFnGtcjBCIa4zBeRUplHgugtXgTghj
	T23LyZ7W7a1xrSHsFbYka9m15i+g91sGqXDdsiZINyP/UIO5NhWPOybD66QqoywPJEs=
X-Gm-Gg: AZFdTZdu5TL8E2/18MvdGcbct3zIDdrgws0O78Ycb7ag2S7bmV8j6VupaGnXyYL18FI
	dWCG/X7FytkYoShfdzZxatDO7hWc1V+IDWHLWyQALleahMmzYaeqz5DEnZfJPoZm3rnWobnU7nv
	qBMsSFFtlUV/kqILL6KftSkhKzjppRPg6ypnMFESiaPSH8FRU+sY9G42srgnXk2uLu4yIW+T3lj
	wdSdGmYbW3ajqQKeXyBIj60m8gr8zyZ7AeCeC5jKNRx4WFtsMDL/N9Y/5DutpHRgHqKYaWxqiJi
	q2DaNE26iqQwUk++/wb3RY12+EBD/lAOmeVyVNF8Y2xZYOVEmXO9kGkYR9RvRTUISXyZV84NaoC
	dhMEuOeMuNjmYvFRfBBV3lyJo6K1byDy7pkQ3Q0kVTAyiYIUCFoDzTbPs0Cwad+OBmq/zVznHTT
	VRHSEMUS2KGBIeCmGRxmvbApiq4Kg4glVi8J0MNTnCdZNw8WRa9Hlg90j+Hv1wrctJNZjxozZIr
	IF4BaPMPCAqdkY3+K1heATqDl0jnFb8qGpKOeri1+68vlotfRTfYNHHugfW9wI4wsPLwo/JeRYF
	eagq+HkcF2Z0wNbd/GgyxDKlnUIQoe5JITYPADUDQquADfTBMCbI41B7BO08x34=
X-Received: by 2002:a05:600c:46d4:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bc19d0b4fdmr49429695e9.0.1796905358881;
        Thu, 10 Dec 2026 04:22:38 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551dasm60943505e9.1.2026.12.10.04.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:22:38 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Subject: [PATCH v4 0/2] (no cover subject)
Date: Thu, 10 Dec 2026 14:22:26 +0200
Message-Id: <20261210-kho-runtime-disable-v4-0-1cd6fb99a347@scylladb.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NTQ6CMBBA4as0s2ZMf0iLrLyHcVHaURqBmhaJh
 HB3AytjjNu3+N4CmVKgDDVbINEUcogD1KwsGLjWDjfC4KFmILnUQnKD9zZieg5j6Al9yLbpCIU
 sLSllveYGCgaPRNfw2tXzpWDQhjzGNO+TSW71vzdJ5KidrwR3qjTanLKbu8765uBiDxs5qQ9G8
 N+MQo4VWcMb0RxLq7+YdV3fKp/ekAABAAA=
X-Change-ID: 20261207-kho-runtime-disable-124ae33ad607
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796905356; l=3734;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=N7wk7QurY4zneyZT0vv6a7gvnBSBpgcOxYOwBa0c1wY=;
 b=NFUnoDqhG7x6vxt8Z1FBFe8qbHJV6TsAMhjrbCejnaySgD4dNQUqzlINO8TYEUJ8gUt1Yoj51
 Mekp46of9DeCuTKlHlQUO+20HALBgSjrImngc2zvPwbes9pJdorxnKM
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_042240_856697_F46E7AE6 
X-CRM114-Status: GOOD (  13.09  )
X-Spam-Score: -2.0 (--)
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

Changes in v4:
- replace release_cma_pageblocks(), which took an arbitrary pfn range, with
  struct cma_pageblocks handles: the page allocator sets up the bootmem
  areas (cma_pageblocks_init_reserved(), or cma_pageblocks_claim() after a
  KHO boot), decides then which MAX_PAGE_ORDER chunks can be released, and
  undoes exactly that in cma_pageblocks_release() (David Hildenbrand)
- KHO no longer touches zone->cma_pages and totalcma_pages, nor looks for
  CMA areas inside bootmem
- retested in a VM with the same scenarios as v3
- Link to v3: https://lore.kernel.org/r/20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com

kho: allow disabling at runtime

KHO requires a bunch of memory to be migrateable. This conflicts with
applications that preallocate and mlock the majority of system memory;
they may start, but any reserve they leave for the kernel will be
shared with this reserved movable memory, and OOM will not be far away.

Since distributions are moving to default KHO to enabled, add a way
to back off without resorting to a lengthy system restart.

This series was developed with the help of an LLM coding assistant
(Claude Opus 5.5), which drafted code and changelogs, addressed the v2
review comments, and ran the VM tests described below.

Changes in v3:
- rebase on the liveupdate tree (Chris Down)
- release_cma_pageblocks(): return the number of pages converted
- kho_disable(): subtract the released pages from totalcma_pages (Chris Down)
- kho_disable(): allow disabling after a KHO boot; skip the MAX_PAGE_ORDER
  chunks of bootmem that intersect a CMA area (Chris Down)
- kho_disable(): serialize with a mutex held until the bootmem areas are
  released, and take it when reading the enabled attribute, so neither
  reports KHO disabled early; check kho_enable before taking the kexec
  lock (Sashiko)
- retested in a VM (2 NUMA nodes, DEBUG_VM, lockdep, DEBUG_PAGEALLOC):
  disabling on a regular boot and after a KHO kexec with a cma= area
  inside bootmem, concurrent writers and readers, -EBUSY with a loaded
  kexec image and with liveupdate=on; CmaTotal, zone cma and the CMA free
  counts stay consistent
- Link to v2: https://lore.kernel.org/r/20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com

Changes in v2:
- release_cma_pageblocks(): check each pageblock with pfn_to_online_page(),
  switch zone->lock when the zone changes, skip pageblocks that straddle
  zones, read page_group_by_mobility_disabled under mem_hotplug_lock,
  cond_resched() per chunk, WRITE_ONCE()/READ_ONCE() zone->cma_pages
- kho_disable(): refuse with -EOPNOTSUPP after a KHO boot; drop the kexec
  lock before releasing the bootmem areas
- debugfs: read kho_bootmem_cnt once
- add the missing Signed-off-by
- Link to v1: https://lore.kernel.org/linux-mm/20261206140340.169986-1-avi@lists.scylladb.com/

---
Avi Kivity (2):
      mm/page_alloc: add cma_pageblocks handles
      kho: allow disabling KHO at runtime

 Documentation/ABI/testing/sysfs-kernel-kho      |  12 ++
 Documentation/admin-guide/kernel-parameters.txt |   2 +
 MAINTAINERS                                     |   1 +
 kernel/liveupdate/kho_core.c                    | 208 +++++++++++++++++++-----
 kernel/liveupdate/kho_debugfs.c                 |   8 +-
 mm/memory_hotplug.c                             |   9 +-
 mm/mm_init.h                                    |   7 +
 mm/page_alloc.c                                 | 195 ++++++++++++++++++++++
 8 files changed, 399 insertions(+), 43 deletions(-)
---
base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
change-id: 20261207-kho-runtime-disable-124ae33ad607

Best regards,
-- 
Avi Kivity <avi@scylladb.com>



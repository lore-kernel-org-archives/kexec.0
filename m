Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CD0606A331
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 10:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3OYUeAhv;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=jpfLs15l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zG1cwWvgaVLIqypTfOlnc/t4sARfZZI6giaIscYVLOQ=; b=3OYUeAhvdkbVKlzwJiogu61P+j
	60iDlWNptIsrqy61ZPvWHGHblKEGd5rHYTpO7fBwgL44fw2Xr7IDLfmwWWpBrKrmGOPxyDh2q83Z8
	iEHVNJw+9LytgjXDYsQPfJV5jfsNyrAHe0fz3ApBTmsgS2iouVk8I9tn5RcJ/iZCp/mhLYHrHzG/g
	Nnp27TKSfz19L4uaWWhEjw9RhaniFxAvFGILCEtRhNo6HuM+MUHWtsh4Wi+mOu7T0+vbZqRyAALWR
	B6GM4YKTWiJ5ycRHR/sQgZnhpqBP7bqMbIYLineUChzztfyaRsX4sJNFnli5Ce4bIEPV/hxabQ6vq
	h0CpAerw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbTX-0000000EZsC-2AYA;
	Thu, 10 Dec 2026 10:34:11 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbTU-0000000EZqx-1Ala
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 10:34:10 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso287727f8f.1
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 02:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796898846; x=1797503646; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zG1cwWvgaVLIqypTfOlnc/t4sARfZZI6giaIscYVLOQ=;
        b=jpfLs15locCse3O1gJH2uYZ3TwuHfLHQjT+8VyuQsmgIPVt1tcZABSHEKXdsyrtxqH
         ED7w06TP573uDofq1a94X3s0X6bFO4ddXU1ZFj7IFSF4Ivb26gRzlTa1ImwAlwUtqHtA
         5E+0wis7CD+AglC0mVUIGndo6kN9O2m71EG7cSbPETrGX7zzBBPBvc3pDyBv4vCT+RRk
         XUIETO3lypyDFX2S/KxFIUaQDKO6oOEHanPfR1fQscuXMN+uFsbMJR5ltLHKo4n/9KrL
         QW4h77PFQ2DbhuhMfGdwZfQ5oXJnawXz9ajl3LsNYamxtK2Sn+taKKtKcnCHCUGefSnh
         9G7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898846; x=1797503646;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zG1cwWvgaVLIqypTfOlnc/t4sARfZZI6giaIscYVLOQ=;
        b=FeZKeHRWgGl/kMi8GoZKxNBw1WYZj5HlKbV7IxGoq2L/AjeZhd2nuD8R5vWxzBlVPJ
         IIh/zQ0kT/bPZdcceknNuAGnj7dhARxkaBPgVprcizthy9vw4kieDMbzocsQBFkRXIbl
         LDgCN+hhSV4k/ImrGwER+q/hei67CqN3NKSWJgfLZVaFfryee2+7Fgp5dqUguoSO0SbR
         Oxnzg05+Qxi1yr3cw2QHC7V4UzCXZJfWZFAZdFE+lSLi1d5SkOTYyLqKHU0F79tV8tmP
         UugR1gtNoLmRTTYQhHXVybA4M4Vff4fZE4/AI8WU1kM1GwJl/JY8w5l/rc5/77HQjSwc
         4ulw==
X-Forwarded-Encrypted: i=1; AL+hErGOdVRxykYirbQOl2qZQKi1/KEOXFZ6VvQliyOMMIGz3E73CRs0DmfwD8O+GVGBr1jzIbW2zA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEeuNmrgX8WrDdACAtcaRKN2HX6GD8+leeS2uL8Pb5xFV1erTJb
	FE0BzkMMWQ3Pqg1xmkeKKf0/wFxXt9Ww2z+huyNEOdbwsS+LFJ3aWcxs4Gfivb4fJHA=
X-Gm-Gg: AZFdTZcnk+IDSATVw8yDvxH0dwYj4vWECcA06wfwgzO7QHGStl1pG33d9HL4JzbiFDX
	NbZaesvG8ma7thOkjdyry2rMUIrNyI6Ye5BfvFF+5zp1/JmKfosQX6ISz+4Lk6kto/Ur9ncKDTW
	VgPDoz4wc2IdYZxrJ5Xg7GL6gLxXgjZ/8M75fILZrAPfyEKLjhqozzOfRemb4TiBU5IH+TLG6KJ
	kcrKECBzAq+Xg16fnuHnitwvk2si9bM5VhphO3cVzOtyj/w9rz6eau6o/rKVpI8WexEwKF7SQB/
	Y6jpbcEBWVmOhQb7A4Lh8l5g2M5eAgClLno2AK0uVZIWueVC5Q2q8zqUTmakttHJGZCbAc9lIrL
	JXVFh1mahmS7QHK6K9UMIfpBIjNifTibCOfh7/fx5Iru/TdIkM2YVzCM4i4RJCsZMRlH5PCUBYk
	IgrGrmFd6B0k9oGnpDNtyGF9rHEKCpc23/6/niPWE7uIEuGK2xqL9Nw2xqhpNCzhPzWJp33Uzwn
	wd3ukzlEAxMdC+qrY9HE2//JGNBzPID3Uf7grTYoL8FNU2Pl7u6rukqNt7htiF0RSF2EqyiJ7sz
	TO9HNhg+KmiMqFJHdzl5BB9sHN9o769Wf/F0tZPQkL1Vkh71WxznP8e+/AEk8ZZc
X-Received: by 2002:a5d:5888:0:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4e047286791mr10278918f8f.31.1796898845503;
        Thu, 10 Dec 2026 02:34:05 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm12300281f8f.44.2026.12.10.02.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:34:04 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Subject: [PATCH v3 0/2] kho: allow disabling at runtime
Date: Thu, 10 Dec 2026 12:33:56 +0200
Message-Id: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NQQ6DIBBA0auQWTsNgoHGVe/RuECY1klVDFhTY
 7h7Uw/Q7V+8f0CmxJShFQck2jhznKEVuhLgBzc/CTlAK0BJZWolLb6GiOk9rzwRBs6uHwlr1Tj
 S2gUjLVQClkQP/pzqvasEDJzXmPZzsqlf/e9tCiUaH6619Lqxxt6y38fRhf7i4wRdKeULoD/i+
 7kAAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796898843; l=3046;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=U66GKINqm3MWomX2U6srA7nQgWnJtFJ+fDSP183JqJw=;
 b=9gf4aRP1pWMzvJJ2G5EATxXXhD59g8k40SPwX8kZfWJ3QZowX/I0zm1JqAHvNlvlbY3aeltWX
 eyD4Ey9yQX9AeW9B6rYjDdQqqARXxrgBJR+WDx1PuUzJwEb/u56lyfO
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_023408_357641_99DB220F 
X-CRM114-Status: GOOD (  12.68  )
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
      mm/page_alloc: add release_cma_pageblocks()
      kho: allow disabling KHO at runtime

 Documentation/ABI/testing/sysfs-kernel-kho      |  12 ++
 Documentation/admin-guide/kernel-parameters.txt |   2 +
 MAINTAINERS                                     |   1 +
 kernel/liveupdate/kho_core.c                    | 187 ++++++++++++++++++++++--
 kernel/liveupdate/kho_debugfs.c                 |   8 +-
 mm/memory_hotplug.c                             |   9 +-
 mm/mm_init.h                                    |   2 +
 mm/page_alloc.c                                 |  92 ++++++++++++
 8 files changed, 298 insertions(+), 15 deletions(-)
---
base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
change-id: 20261207-kho-runtime-disable-124ae33ad607

Best regards,
-- 
Avi Kivity <avi@scylladb.com>



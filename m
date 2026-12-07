Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17458606A31F
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 15:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZfUUkmIG;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=Jkm9o91L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fJQ3ja8X7GUkbxhVaAE5IfeM7V3hWmrj0Bg01xuHrt8=; b=ZfUUkmIG7j0WOkUtO0GBAk+gpA
	qf8xUFvrKPQgSESmXp0Vp62z6td0Vkd9q/bpmbUbKizOE3CHBA+ueDyiwcZLCwYUIFivazZoFmC+9
	Hd1JTmwVKJV/I6GcCb4LbO4hqB7716C3yVtaDgUG0dUD/DDil7ZquLA5jmwc6JEUqGD1sChZd4aNY
	YEDNEsypJoHpgwsA3nW9bbeL8rzCLyGpxPx1hbokIUyCGgh7krADu+Qhb3gY2ih2SA3VqronIbU1g
	XR6DT1HybThjwL0JeKqLHC69nov8ES0fxFJmA9mgjpSGmP48SfQdg0JAprGDvNrDiKIjBKx8+Wtep
	3qwY6jaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaalE-00000006EED-1V7v;
	Mon, 07 Dec 2026 15:36:16 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaalB-00000006ECi-1jMB
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 15:36:14 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso3602880f8f.0
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 07:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796657771; x=1797262571; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fJQ3ja8X7GUkbxhVaAE5IfeM7V3hWmrj0Bg01xuHrt8=;
        b=Jkm9o91LF4OqAgD1xXZYuQnQu7Flf1kCBavujOG1/62G/ttGqgn9DgU/8DB/5V9sCF
         T58r/HZXzxhZLsRBMmBXC8CgO4NcQffJ/8L0X2WtBrbgsUfVtElkRbBvzLb//QYw+o+5
         c61D+L9Zginh38YuHBCK2ofNbA+Z6BpWT2IsylKbNwGbuIC5Al2sgz/jzoo+z/kHwJb4
         bNn0Ulp0M3NSB99L3Cl+vnK7d3Pir0nFNnZHlp1AkeD5ifTMRS0lU0otjRpZGHdPPcsC
         vsucYAQ0YZKUxqoiVCBETfawzKGBGr+PB4d/MwKZFf8jKqPnXeGhqedDZwbtndN52R/h
         jWEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657771; x=1797262571;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fJQ3ja8X7GUkbxhVaAE5IfeM7V3hWmrj0Bg01xuHrt8=;
        b=L6ElkRyDGMe2b80h79jTWzws73loTewXhgDSoICf8xeFtsuXczbLmB6Mhd59ghmHC6
         t0hu0XLv+wznVPuG9ALI7ZfMYNBT+SVZQUibd4sqfK8GeN6XIwDsoFXfxqaqdAg6vJJF
         GUODiahQvZ6HfmaH1HLWzE0XvzvNjWtTxMVGY/Jol9yM1Rf2+7IaUSfV8Jk5BdPPE+on
         XEb+FQgAZzvTSIAHze85mhIf/BIUNDhZNx8VLU2XKyZTvWHxQAruUImZy2HUXIsNVVSb
         0Aoy/fgpu+WMeAq3wyxwrPgPTkNlvOQ3/EXl0NmhSjBFUtJNkfSv05vlmGoDQM+pq3EX
         3wpA==
X-Forwarded-Encrypted: i=1; AL+hErHK9ReCxPpyD0FZc7RVs5cOZPJ2gQicVrhNyty18WpQ29F1GX0r1lDgnWEoRPe1p/KhTd57+Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z9nOdhuEq1cncjP25IgkUHsVjyKkWPWYY4l4D56k/GPxAWY0XtL
	j65UitmPjazdDcYsqJtmXH9jqabT9PgiFpQpq+RLky6easp0FTR0OrRrVeddrVD35MM2CWkAXIx
	G0BB0
X-Gm-Gg: AZFdTZcf2BJQipXCLH31EHcWxmIRo1tgB4s2cEhN7r4mlKu5iFas1bmbavM1sBZ5qSA
	lF8mh2eZ7faIvQlAm5XyZqowDd9L3jcUF3VXeQM1u7QY9Osk1bwxr6Yi+SQ4i2HBaVcr0tNK5Tm
	FP4o47fqKpNt4idzNOWBps9IKOcDGzbtlhy9nAh6cpNZOu8OlDpIQdivLjINgqN/0ieFi5RJord
	FJV89J853p75nEnMIc5UCBZ1C5o1g1yv1WBcsgctWTMyZwndHEheCgkzf6gO5WZTDGJ0V4Ql5b4
	Q5rzkdzIBuZT/NMbZ9FwkYxEsE7AfHF2I75tdLHbEq51ezpdkw6XrYnZjQM5W8hzIAPlzacJdSx
	apUHc7a20FHKM0hdksitHD7WECH+qgGtaA1OSVEzplvRczzthGocrYo5ub5oeifoaOF+ejzXSPE
	Y8ZuKmQsLEtmuY1h+04HAAy62Yvl9rngUzAdz0h/EKTyvDld+Unu3lEQ3UQ6A4FpBB4o41y7Ryl
	Z+gSns/o5jTm4KwLNkU0TzQoAyfMbodRWlr+eNBWis8tUetBYZu52wDsQoBQjB2SLw4iJlSUocG
	rXGSLzhwh5Vh9P0UOosspwPp935kWE3CBxPUenx4iQvHXoxqz7E3NqDg99IhQpWK
X-Received: by 2002:a05:600c:1d15:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bbeb8d0a28mr228434075e9.30.1796657771093;
        Mon, 07 Dec 2026 07:36:11 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17ee1fbsm127814355e9.4.2026.12.07.07.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:36:10 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Subject: [PATCH v2 0/2] kho: allow disabling at runtime
Date: Mon, 07 Dec 2026 17:35:50 +0200
Message-Id: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AHEUhVyldpGbUoW0siRVBv
 LvgO8A7UDSbFng6kHWzYkuCJ6kIwxzSpGwRniBOulpcz+954fxPq32Vo5Xw+ijX0gZtmhA716M
 i/LKOtt/r43meF2LQQwVlAAAA
X-Change-ID: 20261207-kho-runtime-disable-124ae33ad607
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796657768; l=1853;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=Xm4TQ0wNqxpkn0hjXsejxaPEVdJONCZ9yY6DuEdTOBo=;
 b=QyPt1PGZOoDFXa70If/JEbKQ8ONT+W8CxJxMKS4HS5shW6D8ZdEuHy+VKEefrcoPYwhuu/2At
 ZnY9vPQD00MAMAhvXH/5YH2YzgeIaHerT/LkwLFloQ4gv37Xx0f95gp
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_073613_480169_7EE20569 
X-CRM114-Status: GOOD (  10.36  )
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

 Documentation/ABI/testing/sysfs-kernel-kho      |  13 +++
 Documentation/admin-guide/kernel-parameters.txt |   2 +
 MAINTAINERS                                     |   1 +
 kernel/liveupdate/kexec_handover.c              | 144 +++++++++++++++++++++++-
 kernel/liveupdate/kexec_handover_debugfs.c      |   8 +-
 mm/memory_hotplug.c                             |   9 +-
 mm/mm_init.h                                    |   1 +
 mm/page_alloc.c                                 |  85 ++++++++++++++
 8 files changed, 254 insertions(+), 9 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-kho-runtime-disable-124ae33ad607

Best regards,
-- 
Avi Kivity <avi@scylladb.com>



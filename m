Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09EE606A31A
	for <kexec@archiver.kernel.org>; Sat, 26 Dec 2026 10:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nmTjO9NC;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F6CtEGNV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:MIME-Version:Message-Id:Date:Subject:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eoYfnfVj3jHXp0zgM5lUeWo62ybA+2TAT6HdHpansdQ=; b=nmTjO9NCRjZs/N5hgsgdm88wH8
	UwDIL0TJXlzwE1HchfdK4wMNby6SRx6f9lvNkDZ5xLz07o47iSTD/8yH7WSf4p7bLbRncptkwDGMZ
	H4dhk65D513aHsxsLZTAd1n1I7x7x4h272JDlfWVKBkTYkSmIX0c3TpuySSa28u/YCQLZMbsg1/aH
	DZu7knNEreZQRFG+w46I089jd3W6zke8SkmZIhm8rqvFpLktTSNP+TdSbWYMr+kxqAoyTB3QcSzHm
	s1Z4XbGw07U/x7PIkP5Chd6sqdMjtzNLPj5mZb6fZf15Nnc7jmYNY1FWHDs7SJCWJ2gSbx4kzk0T1
	r8Ebc/qQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPNi-0000000HL6m-0lmd;
	Sat, 26 Dec 2026 10:52:10 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPNe-0000000HL61-0A3M
	for kexec@lists.infradead.org;
	Sat, 26 Dec 2026 10:52:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798282322;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=eoYfnfVj3jHXp0zgM5lUeWo62ybA+2TAT6HdHpansdQ=;
	b=F6CtEGNVHQa+7rb73JyT2pnERz8dtftZLRCPsTdWmIQOkTdvbPPM8C+8a9kD9aWh8bSGb0
	StiuhBdUQJvEOSSU0q18J/Gcezg9JMn8wJYEmCyCwwBWj3zC61pW0DFp1WTvD7qhfhQ1II
	6qgWaTKIw5mMcB+1Ltg7EiTWaiUEEN4=
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-338-Lc6JEvRcO0uXVltFLbqtIg-1; Sat, 26 Dec 2026 10:52:00 +0000
X-MC-Unique: Lc6JEvRcO0uXVltFLbqtIg-1
X-Mimecast-MFC-AGG-ID: Lc6JEvRcO0uXVltFLbqtIg_1798282319
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f716ab12f6so53209685ad.0
        for <kexec@lists.infradead.org>; Sat, 26 Dec 2026 02:52:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798282319; x=1798887119;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eoYfnfVj3jHXp0zgM5lUeWo62ybA+2TAT6HdHpansdQ=;
        b=uzIbLu9tAgyDuSBY2I310weNrpSPtkdDqpLRVMLwZ8Ry8l/H9Toq05whafbL99Ljic
         WAI+AYxaEiHsKx0pzcov9OlqKsuyAzyVY1CGwZN7XoWUWT3XmI7Oe9IdIj4SXWmirbYd
         tJE/DrPWHdOp+cUjv+z/gPzqCD+pQofGretkdXs1yjpGLbq8cbsSprkG9k1YD6z1pX03
         7U4UsRskjzRU0hoQNc6HUUyKhSVImsuBcZ9R99CuUyin3yxyVUMz0pqjS9sIx0RZAlKV
         xA5SwghP8h3ZF4Qa3hT0AFm70whg9GnLB0d78yrknKMxLTHUWi7WHzpsACgFuZgvBN5f
         rb6g==
X-Forwarded-Encrypted: i=1; AL+hErG0CessHHcu0CmoZWXNvdMklFlEGYtukD8y50AEWaGiAjpNRD8sOI7VsYSzmymJXUiGFIihnA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHxMtnTjzxOOMZT+t0luqXLpFQrxoxjakbWuuDJ/J/GRL0E2rSA
	484lXAoknZ1sGNvDbVJOH56qMTZ5VZ4ECBK+EeyIsE3F8E/M4CGhxC3ZWbXpD9WkYbrKNa5EEqo
	Mo4wVKkMzzZmSTADBq1/ocI+LMdQcHRCiX96MWnM72K2VbHDyJQzTlmWYT28THA==
X-Gm-Gg: AZFdTZfbEtqhnZX9AIGAUgowkR1RhgCpYSLs5Slg7RabyBsnIPUFJVvzg9rkV4Xs4MK
	0GFotsloWNsA7bT/Q8yZPx1jmNqsHRA78nEUQbC31TdzTfY3f8CJ1yBzEjE8gRlkx7iE0BGrm5X
	X/n8DBDUKdFPUoCPCENDDIGxkNz/JaaRJLvvuDWwlyK5NwKPtFuVbVTT/ul6ZAg5kAGirGILVUj
	aCgeZML/Nw/FKI5hv75/wr5796f7VrRRncGKkiHwIzPRtgP+hqImrv823VujzwE+I/qZapRJ0oF
	XXrHjQh8vlDFKgPi4FwOocByt3TjstJ1WKrOcH/B9E5IzmZEwT49egc7CAqiXVzdM4rboc/2p58
	tgJPpi4yg2ODXot8ihIAsxK3xnBWVPB7Ip7rxA3JqcZQ/aJGdV3w4AQAICODDpMCrWtavFbaWVF
	uMhxHxzHyO
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr135513155ad.35.1798282319348;
        Sat, 26 Dec 2026 02:51:59 -0800 (PST)
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr135512955ad.35.1798282318905;
        Sat, 26 Dec 2026 02:51:58 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc4:f39e:e5a2:d573:bcfd:2142])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm147058825ad.2.2026.12.26.02.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 02:51:57 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Subject: [PATCH v5 0/3] arm64: kexec_file: load EFI zboot images directly
Date: Sat, 26 Dec 2026 16:21:38 +0530
Message-Id: <20261226-zboot-loader-v5-0-7e98991a91d1@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XPyw6CMBAF0F8xXVszffCoK//DuChlKjVqTYvER
 /h3C24Q4vImc+7NvEnE4DCS7epNAnYuOn9NIVuviGn09YjU1SkTDjxnHBR9Vd639Ox1jYEiCIV
 ZWeVggCRyC2jdY6zbH7453qsTmnboGC4aF1sfnuNex4a7P9Udo0A1V3kmC6hyy3YB60a3G+MvZ
 Oju+EQzmGmeNDIN1lptaqYWWkx1MdMiaaFEgbyA9J9eaDnV5UzLpCUYKVhaLjPzo/u+/wDYuUW
 ldQEAAA==
X-Change-ID: 20261209-zboot-loader-e039e58b60c0
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: x-0PqKKd60CNOEwQIAYdoyXdOpuXCY4uqKvsZ48fCck_1798282319
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_025207_352134_653D72B6 
X-CRM114-Status: GOOD (  16.67  )
X-Spam-Score: -2.8 (--)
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

On arm64 with CONFIG_EFI_ZBOOT, the kernel a distribution installs as
/boot/vmlinuz is an EFI zboot image: a PE/COFF wrapper around a compressed
bare Image, with only the outer PE signed for Secure Boot. kexec_file_load()
has no loader for that format -- arm64 only understands the bare Image -- so a
zboot kernel is rejected at probe with -ENOEXEC and cannot be loaded. Under
Secure Boot, where kexec_file_load() is the only interface that verifies the
signature, this leaves kdump with no crash kernel.

This series adds a kexec_file loader for zboot: verify the PE signature
over the whole file, decompress the payload in the kernel, and load the
resulting Image through the existing arm64 Image loader. Both formats
Makefile.zboot can emit are supported: gzip (default) and zstd
(CONFIG_KERNEL_ZSTD), including images built before 0b2c29fb68f8 that
used the zstd22 name and a trailing size word.

  Patch 1 adds the loader and the CONFIG_KEXEC_ZBOOT option (gzip only).
  Patch 2 registers it in the arm64 kexec_file loader list.
  Patch 3 adds zstd support.

Testing (QEMU, aarch64), for gzip, zstd and legacy zstd22 zboot:
  - with signature enforcement (lockdown on): the signed image loads,
    unsigned and tampered images are rejected, and a crash kernel stages
    (kexec_crash_loaded=1); with enforcement off all of them load.
  - a malformed zstd payload is rejected before any allocation, even when
    the PE signature over it is valid.
  - the bare Image path still loads, confirming the loader list ordering
    did not regress it.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
Changes in v5:
- Rebase to linux-next next-20261221 (742bc5bf1c12); no functional change
- Pick up Acked-by from Mike Rapoport and Reviewed-by/Tested-by from Chris Down
- Link to v4: https://patch.msgid.link/20261218-zboot-loader-v4-0-40c431cd185c@redhat.com

Changes in v4:
- Patch 1: add a help section for the hidden CONFIG_KEXEC_ZBOOT option (Mike Rapoport)
- Patch 1: pick up Acked-by from Mike Rapoport
- Patch 3: reject zstd payloads with trailing frames, matching the gzip path (Sashiko)
- Link to v3: https://patch.msgid.link/20261217-zboot-loader-v3-0-3937e270e58a@redhat.com

Changes in v3:
- Patch 1: make CONFIG_KEXEC_ZBOOT a hidden bool that defaults to y, since the prompt did not buy much
- Patch 1: reject an Image whose image_size is smaller than the payload or
  whose image_size + text_offset wraps, per Sashiko:
  https://lore.kernel.org/all/sashiko-outbox-261131@kernel.org/
- Patch 3: accept the legacy zstd22 compression type written by kernels before 0b2c29fb68f8
- Link to v2: https://patch.msgid.link/20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com

Changes in v2:
- Patch 1: fix Kconfig placement; fix header (load_size/static_assert/MAGIC/PE checks); harden gzip; add memsz overflow guard
- Patch 3: fix zstd size discovery (FCS + legacy fallback) and help text ( Chris Down suggestion)
- Link to v1: https://patch.msgid.link/20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com

To: Catalin Marinas <catalin.marinas@arm.com>
To: Will Deacon <will@kernel.org>
To: Mark Rutland <mark.rutland@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: Baoquan He <baoquan.he@linux.dev>
To: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>
To: Nick Terrell <terrelln@fb.com>
To: David Sterba <dsterba@suse.com>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: kexec@lists.infradead.org
Cc: linux-doc@vger.kernel.org

---
Mukesh Pilaniya (3):
      arm64: kexec_file: add EFI zboot image loader
      arm64: kexec_file: register the EFI zboot loader
      arm64: kexec_file: support zstd zboot images

 arch/arm64/Kconfig                     |   1 +
 arch/arm64/include/asm/kexec.h         |   3 +
 arch/arm64/kernel/Makefile             |   1 +
 arch/arm64/kernel/kexec_zboot.c        | 364 +++++++++++++++++++++++++++++++++
 arch/arm64/kernel/machine_kexec_file.c |   3 +
 kernel/Kconfig.kexec                   |  15 ++
 6 files changed, 387 insertions(+)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261209-zboot-loader-e039e58b60c0

Best regards,
--  
Mukesh Pilaniya <mpilaniy@redhat.com>



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0841606A684
	for <kexec@archiver.kernel.org>; Fri, 18 Dec 2026 09:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kPH7FQLU;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UwSiNbS0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:MIME-Version:Message-Id:Date:Subject:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tj9DD+YDZumYtmTsXimp8zrkXwqzc32PYSnXtOWZiQ8=; b=kPH7FQLU3znK82XnFllNZM4MZF
	qwjMd2AnOb/akhrRtrvfiEIFykmMbkT4RUz7C1ewJj3XxyTi8oIDfMWA1YpVNrVjKEZZuCPxb962t
	FzjAVS05uR771hrV/rmHYPQcHkqF2x0C6bWGSAhBQcdOWk+hZtHWhmXwF5/4dkF9VFPH4Kte089Ee
	fLixuy2S4XxMEcKCXb466bTlRpeCzcx410mMqSEhMYgW6HaJ63JlyHGziH88Jh2LgTvEUjFaiIQsc
	JJmdTY/XQM7rgggjqgoCgaGvLA5IPzA7kuMDp0CnCkl/IV887fxNhelckfmNld17hG9clrGV/rAQ0
	XbhSxDgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU0c-00000001kgX-2CjD;
	Fri, 18 Dec 2026 09:12:14 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU0W-00000001kdW-02uV
	for kexec@lists.infradead.org;
	Fri, 18 Dec 2026 09:12:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797585125;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=tj9DD+YDZumYtmTsXimp8zrkXwqzc32PYSnXtOWZiQ8=;
	b=UwSiNbS0bebDoet7Rw8BFjMAzPLPfvBgpZK101Ij0bHzJRHiXe//pu3DFViar6OeRJg3F6
	8bTKdbZkt6wQTTCedGz/u7brPVzxUM9V4n1LVhzxqNf3lsxnXzyQ9/cdRqIu7WxULnVrRJ
	HugNu8tHjbQCcB1vs3FsoNPrJN3HRfA=
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-513-Hm7cGK4hM3eVDC1Cqm6Iew-1; Fri, 18 Dec 2026 09:12:03 +0000
X-MC-Unique: Hm7cGK4hM3eVDC1Cqm6Iew-1
X-Mimecast-MFC-AGG-ID: Hm7cGK4hM3eVDC1Cqm6Iew_1797585122
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so2071819b3a.2
        for <kexec@lists.infradead.org>; Fri, 18 Dec 2026 01:12:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585122; x=1798189922;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tj9DD+YDZumYtmTsXimp8zrkXwqzc32PYSnXtOWZiQ8=;
        b=HJNBfGtoNI3EnHVtxA0BdWpZ+eDBO00JihchbqoU/QDD06fkAKG6me81lSAL0097tg
         b0g586MfNl9kkO3+RkuGtT3vS+jqhrYI8uq8uKZl3W6NVJVNcbDcv9gQF+ArzJEA+3yA
         QXoGfSuSq0iOJAYdiFMELdqYjJXrclmxw358187LRpOJ8qWi2RoKe25v6vvlpH16M35T
         FrSGl1LCjOpAfOJ355WppGm+CXrAPl4TzEVWwgGCu/FPeEWAFQUzMKbGrK9HX/Sp733r
         Cam5hze+ljYkUXSrjlPyBvAu4H4CgGnZmDUBzKOEB1udQHriI1HcCdgjAqXV4xrTcLWL
         3xPQ==
X-Forwarded-Encrypted: i=1; AL+hErHCTnhZodxuTVtcIO8jElvnjWSFv+ulVN/meqEOEVGxbIfn47p9ZG6muDi7XEI/reyy+XQPJg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFVAU7hWyMVIETejefdsmRyffCXRBg0oQdfa7wDzVHLQNn4m75v
	2wpOWcSgnDURUHnTwXfShH85VSb7N8eBKQZAnkeHn7uDArrJCYtpAjJ+GmjNBPMEM1JkIMbd1S5
	93hYQ59AsNpS8nJokW14TuHX0V7ikXLDRu/m9yD6PctN55YsC1gSnYep+Vxk23w==
X-Gm-Gg: AZFdTZemYeUCIL50M4Z3rek+mvCgJFIDxOjmLmK2fGrurA98Jty1DSktHANUURZcOdV
	i6qi+p1ez9AKJWamawKhl3RQneOwqsaC7s5zsDrVsgh9CA8MIef7me5eWmBSgKY+R0qIniG47sn
	mJDKHUJQsym10O/ScTMwho7Hqtz4WsddFlqBhq5xaWvpiAEeyhEWlbcwSjiyJZrYhbdcwntUZ2w
	682kYvhaRoe6IdfjFWydLvtVzcmkwOBNPdJup5bHvVk7eGx7WhitLZr0O1qzMGPsAiX3LxMzIXv
	YbqpOEi0PPpuYEC1suAPF00Odzy4BN4IiWseqtmD63Bm4VXJaRNXHr+6caIyu+woaflahIA6o54
	ttuUuT87CKmzRnUx8f1QhWvbW8xtZpXlnp9N8ZzsiAZXf+MDAI5E4XCU4x4YTs7i4IMWsGVQ6w7
	fDdn25zQA=
X-Received: by 2002:a05:6a00:99b:b0:8e0:632:bf4 with SMTP id d2e1a72fcca58-8f22c140de1mr1443514b3a.3.1797585122340;
        Fri, 18 Dec 2026 01:12:02 -0800 (PST)
X-Received: by 2002:a05:6a00:99b:b0:8e0:632:bf4 with SMTP id d2e1a72fcca58-8f22c140de1mr1443484b3a.3.1797585121813;
        Fri, 18 Dec 2026 01:12:01 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc4:f16a:5ac:de56:d230:4043])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f7dsm10661122b3a.29.2026.12.18.01.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:12:01 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Subject: [PATCH v4 0/3] arm64: kexec_file: load EFI zboot images directly
Date: Fri, 18 Dec 2026 14:41:45 +0530
Message-Id: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XPTQ7CIBAF4KsY1mIG6I+48h7GBaWDxWgxgI3a9
 O7Suqk1Ll/yvjeZngT0FgPZrXrisbPBujaFbL0iulHtCamtUyYceME4SPqqnIv04lSNniIIifm
 2KkADSeTm0djHNHc4fnK4V2fUcdwYG40N0fnndK9jY+/PdMcoUMVlkWclVIVhe491o+JGuysZt
 zs+0wwWmieNTIExRumayR8t5rpcaJG0kKJEXkL6T33pYRjedyNpjzcBAAA=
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
X-Mimecast-MFC-PROC-ID: qrn9ds107l7SjJfFEvBwS7j7EVR2pKoonUqWbqwAM84_1797585122
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_011208_117056_16174BD3 
X-CRM114-Status: GOOD (  16.01  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-zboot-loader-e039e58b60c0

Best regards,
--  
Mukesh Pilaniya <mpilaniy@redhat.com>



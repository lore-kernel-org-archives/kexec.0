Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96C8606A31D
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 12:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pX5dmokH;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NwYOaOhS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:MIME-Version:Message-Id:Date:Subject:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hKAO+9Yfy6BLMBFooFH3+o3AwrhZ+Xtn/jyW8+NG0hs=; b=pX5dmokHyPGnDotoctj27uCii/
	SfhSOs5Ux4t5LInh7cTIOZPN7meyDwbKZgroF5E/LkZyAhXf6tw36ydWzk18Xaue8ODRT9bFelUYR
	SlyKL4nyw0JkZeo4xhkXeaPX0jnTdibT6fNyxjPwOK5xZ94s7+F3xciyBX/tVn3AszXLYtG0HcZV4
	P19ZTFT31OjBjIIwgi5s72qYSJ3n0uHuqBFoV/8sFQOnlueOo5+mSSxusRgupL2NMT11jXcGGugnM
	vuB1DwlwIZL40mVe4POjOvOuuLmAlUGAVh4qnjSAg5rdGn+ItEPyFj81utft84Z8wCz2z7gnAPOsy
	T0PGCknA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB1O-0000000Gnln-3C8d;
	Thu, 17 Dec 2026 12:55:46 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB1K-0000000Gnkq-2q2a
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 12:55:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797512141;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=hKAO+9Yfy6BLMBFooFH3+o3AwrhZ+Xtn/jyW8+NG0hs=;
	b=NwYOaOhSEY9XzZDVCgDmGcgAgwU0ePp8WDSxGIysjHZxIJu38dho2Z4V1X++te88/U82t8
	NOSwhP1e3jQn/ktJCmFt/DOROZvn2wH9r8Z9GuzLo0a7u6f2F9hL0KsmLBJBYZIdqM0URB
	yCwyCcjxf3hYWiE2ExA/v+oOWuyRru8=
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-629-LJPC8A63N1mnp9IKueGdFw-1; Thu, 17 Dec 2026 12:55:39 +0000
X-MC-Unique: LJPC8A63N1mnp9IKueGdFw-1
X-Mimecast-MFC-AGG-ID: LJPC8A63N1mnp9IKueGdFw_1797512138
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e263eb939aso1013025b3a.0
        for <kexec@lists.infradead.org>; Thu, 17 Dec 2026 04:55:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512138; x=1798116938;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hKAO+9Yfy6BLMBFooFH3+o3AwrhZ+Xtn/jyW8+NG0hs=;
        b=eb30R+SARweXpaqRYEJqvxbfqV/tPeZd16B/OYmWDodBVp6v2BAEm1oXFhrGRDApGy
         wGLZZV7AoebjChjQ2J4pni8hitU3MFkoSDQ9ZauewMQ8e0X3aWBiv8sdDv2rPI/3JPhc
         9rarZE+ya640+ukIiG64G7UE9DyP5bSAyesbSQawCMOh8/Zp2GxnQtHYMGUW9DM2Kc7m
         63VtVar4IT//NpCusAF4U4tTbpiDXZYe0g8GH+jO9Av7a3ikXs5OV/dM6SAcSKFnElHK
         PBGSpeXnLco3KPjpwugE/KEkWL2JAo5BedLS9YUzcZ5S5z9gTTP8ihEGlIp2YxjRkCkA
         +23w==
X-Forwarded-Encrypted: i=1; AL+hErEtkEDdJuYwFbAawarBdsa/4JIhqqz2g7KRh2lILuJSsze2yqUChdVPlO43hS3N0+s04vSUrQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGVmOYFJ6Fgi7SIWP1uGoT4vZoq9qJFPF+hJAO54qlYqFHwOLF8
	KTMVwh9bRYKVKLP5iB0+L1W48lflYuzv66NA+OWneodQt77FF3Y0qttolWJLUADlzmhf73eSwBD
	DGXRT6iu6UPszRgvnAiBhwavgpNFEz+3at90sC558wwr5V58DM/Z7brFhee2wSA==
X-Gm-Gg: AZFdTZdM9+SMVPT72MD3D4LrlGObv403WYC52oWNEHGYB3IpWQDwrSoWhr2cMvxrZHw
	gH/xNHvJa0ebdmt5UErLgzT1qAK7+e7vBzkQLjJqZ0lOrJyFv9BqgW8/Z0ijOejrL9rMZOD1JXl
	T62eac+OJb+u7qbrluPm1XQWyGjwOYs3Jc/710u/O/jUJLJzMT+uaNnLxDcgs7fTBspPSya4aRs
	KFx01Q+FVyREE4ghOUo01mspwmnd7+FTII8PHhDaDTgMnJH9X+sF9nkPet10smB6YkDPISWbeja
	tY9nY+rPMYZ9tGAOZqrtG9bSKQuFLPsSAuTRP/8uNdpn1sz0us1KgqDITQDkILBR5vwHpOO+K1w
	h0hOsO/pbyxzE+oBoxJocHIZSdqmlpylUybkU0OSawTQunwMfE71NS3rRpNtNk+s7bHp9eKUsCY
	E=
X-Received: by 2002:a05:6a00:2c89:b0:890:92c9:9630 with SMTP id d2e1a72fcca58-8f212b9b190mr1380796b3a.60.1797512138243;
        Thu, 17 Dec 2026 04:55:38 -0800 (PST)
X-Received: by 2002:a05:6a00:2c89:b0:890:92c9:9630 with SMTP id d2e1a72fcca58-8f212b9b190mr1380772b3a.60.1797512137774;
        Thu, 17 Dec 2026 04:55:37 -0800 (PST)
Received: from [127.0.0.1] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm8270505b3a.53.2026.12.17.04.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:55:37 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Subject: [PATCH v3 0/3] arm64: kexec_file: load EFI zboot images directly
Date: Thu, 17 Dec 2026 18:25:21 +0530
Message-Id: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw7CIBQFf6VhLeZCbbWu/A/jgsfFYrQYQKI2/
 XehbtTE5SRn5owkoLcYyLYaicdkg3VDhnpREdWL4YjU6syEA28Zh44+pXORnp3Q6ClC3WGzkS0
 oIFm5ejT2Puf2hzeHmzyhiqVRFr0N0fnH/JdY2f1JJ0aBCt61zWoNsjVs51H3Ii6Vu5DSTvzDZ
 vBj82wjE2CMEUqz7suepukFh59ZZPkAAAA=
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
X-Mimecast-MFC-PROC-ID: kjE_DlLIhbQvooiLROkcEt3EocbEIDxBRZtJLXi8nz4_1797512138
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045543_314731_63F315A6 
X-CRM114-Status: GOOD (  16.21  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 arch/arm64/kernel/kexec_zboot.c        | 359 +++++++++++++++++++++++++++++++++
 arch/arm64/kernel/machine_kexec_file.c |   3 +
 kernel/Kconfig.kexec                   |  11 +
 6 files changed, 378 insertions(+)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-zboot-loader-e039e58b60c0

Best regards,
--  
Mukesh Pilaniya <mpilaniy@redhat.com>



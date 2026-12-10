Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F6A606A32E
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 13:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hHdd4ojY;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a62L8yT8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:MIME-Version:Message-Id:Date:Subject:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IZNH4UyTgxAerYCcPqyhD6UHEPd4kE/w9fl9XjIf9bA=; b=hHdd4ojY3xRztxxo0KZWon04PZ
	NpeRgn/KbR2DV3dJkkO2gKoAevmYzdIFo+3aPFZ2Ns4Dk9dnX4ugnU6WTWothqikwDQWG08zO9wl8
	TX2SMfUlNofsXJil4Z1VoIQ+ui/SWoZEGFSeE22+uPjBKwOM0vwxrSSpEce8rrRhAO4Xs6lotLN0H
	BBbdsrZHS0W/BGZVBkDfdaLZVXjDOcfLjaIzgbjSWyBjKUjqr+FPpQFSgo+y9Mfmt1JUfpkgl5EXB
	ERAe+QAPcrqof7B5x7+vTKnVHp4MjfH6wZ8Gdg78+2Qer5TVZfEyl284krOUhT9O5q9Ag1Vd8//2t
	fIYQ7Hjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdkq-0000000F8S3-17SI;
	Thu, 10 Dec 2026 13:00:12 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdkn-0000000F8Qb-1C34
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 13:00:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796907608;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=IZNH4UyTgxAerYCcPqyhD6UHEPd4kE/w9fl9XjIf9bA=;
	b=a62L8yT80NSohTpWPnkNjgshjIF5+ohVmue3yLhxNZwMQXqh9R26EUakY31M6YNdiK2iq5
	Zcs7i50qxW02i9uMNDPJadc0iH8aBOJZvvyHM6Xbp5Pk4G30A6TgIWz+xjxuPc1CAoDPPr
	++lJizWzr046qywkNNU765PtQIQXY8U=
X-MC-Rep: binary re single
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-606-ub7NJgRoOjiVxEo5CPIi5w-1; Thu, 10 Dec 2026 13:00:06 +0000
X-MC-Unique: ub7NJgRoOjiVxEo5CPIi5w-1
X-Mimecast-MFC-AGG-ID: ub7NJgRoOjiVxEo5CPIi5w_1796907605
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0a5868265so19548985ad.1
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 05:00:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907605; x=1797512405;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IZNH4UyTgxAerYCcPqyhD6UHEPd4kE/w9fl9XjIf9bA=;
        b=KBi5vGaqK76b8SQtMcvLthF8AxRS8wSYgDk2cnCZAWGBaFHi6UOZ7koVD1BvVcU6AQ
         RcS8gK7DqBxVwsrDKGyBhtqmale0uRA1Cs1me24uouEQh4ZgL6kRirofGrt/Em3/NilK
         nAPeTMj0JjNUD71Dk4fl6b9VIkvybGDaACudiMlXCzZ7J8aAPYVWESp0DXY2Hh8r6tFS
         922V3ErkpuaPYb3TZ4ARPZn1juB2yfyIP7FPvR9wiEaWjSJP8RB8mFjEYqyJwXBu7nZa
         z7ZnZ9kYoNjMnEyVTOnup09Z3E8jR34PDcERalcMqN1VqReFHba8VE7r5WF4Ri/n16U4
         UU9g==
X-Forwarded-Encrypted: i=1; AL+hErHG+iJMw0hC0e0dO/YaMtVzK4oqhpkwoi8fn/k/fa6lZcQoqOCtLrDiwEUdRaT8zLkzzSlm5A==@lists.infradead.org
X-Gm-Message-State: AB4q+uEKOdWamQ6VeffIo+0JxyAB8r7ROmH7lllLHK5TNUMbkbAKbuKc
	eceGErD000Syh9AnI/BGA5uCS9LUZeOIFFVHuETyYCh3NEUCquhlUkQPqQhW0aJz0LtQevAsKuX
	LSu5t2BJPg78LtN+sMbwkrTnDwXgbSM74WVDid5DLZst8iAkE/N+EoM1JxTxCwg==
X-Gm-Gg: AZFdTZcc++0aeOmSICBQ/T/82Bycp4NoWphuW9/UnON4l8YHlOkYnJsHCw0Jaq2eFrP
	cvVoupWF2hHwxXzhGEiOLm7GexA+3FsGW1hf34eosXkJlh8hN/X8dgGB7+Yuqw7jIx9vwiZ9AM0
	mjsqHcAcaOO6jfXpERCh/86ws+aLBq+2V4OvTB8nljrRbBL6166n2768/AAQtNB18WBula4Ug4w
	V9BEja3bnqwP3syS3u8dL6cCgZngUBoYo7V+v7/tvC3KUqxzUvgi/IiiCOhHp1p6fQ5hcaZrCO7
	ECARI4Bl2ypcN44ZIv34Z0ai1lipSRDIQO9lX2dDnE6M1czUkPd9OGHW2PzQy92+6cmVAbqW+Dj
	89gyHlyA6fmzis1PsPQRntpVibKjsuNYcN/HM/+mTJY7Rd+1hN3Crde6V9SD7PHQ9G5JKa188rg
	==
X-Received: by 2002:a17:903:1b44:b0:2ef:ef0e:df69 with SMTP id d9443c01a7336-2f42c5363d6mr54401835ad.36.1796907605002;
        Thu, 10 Dec 2026 05:00:05 -0800 (PST)
X-Received: by 2002:a17:903:1b44:b0:2ef:ef0e:df69 with SMTP id d9443c01a7336-2f42c5363d6mr54401335ad.36.1796907604435;
        Thu, 10 Dec 2026 05:00:04 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:58a1:b4c0:e18a:84ef])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm39437345ad.60.2026.12.10.04.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:00:03 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Subject: [PATCH v2 0/3] arm64: kexec_file: load EFI zboot images directly
Date: Thu, 10 Dec 2026 18:29:43 +0530
Message-Id: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNwQ7CIBAFf6XZs5gFLdqe/A/TA9CtYLQYwEZt+
 u9CPXucZN68GSIFRxHaaoZAk4vOjxnEpgJj1Xgh5vrMIFBILrBhH+19YjevegqMcNdQfdQSDUK
 ePAIN7rXmzt2P41NfyaTSKIZ1MfnwXv8mXrw/6YkzZEo0st4fUMuBnwL1VqWt8XfolmX5Ak2lM
 di7AAAA
X-Change-ID: 20261209-zboot-loader-e039e58b60c0
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 9YExla76VfzL7vNcpyPtM8YnBOuoMJknv9-d0pUsgjw_1796907605
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050009_391057_CB1FD0D8 
X-CRM114-Status: GOOD (  15.33  )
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
(CONFIG_KERNEL_ZSTD).

  Patch 1 adds the loader and the CONFIG_KEXEC_ZBOOT option (gzip only).
  Patch 2 registers it in the arm64 kexec_file loader list.
  Patch 3 adds zstd support.

Testing (QEMU, aarch64):
  - gzip zboot with signature enforcement (lockdown on): the signed image
    loads, unsigned and tampered images are rejected, and a crash kernel
    stages (kexec_crash_loaded=1).
  - zstd zboot: the image loads and a crash kernel stages; the signature
    path is shared with gzip and unchanged

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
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
 arch/arm64/kernel/kexec_zboot.c        | 351 +++++++++++++++++++++++++++++++++
 arch/arm64/kernel/machine_kexec_file.c |   3 +
 kernel/Kconfig.kexec                   |  20 ++
 6 files changed, 379 insertions(+)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-zboot-loader-e039e58b60c0

Best regards,
--  
Mukesh Pilaniya <mpilaniy@redhat.com>



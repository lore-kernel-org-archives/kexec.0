Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286F9606A689
	for <kexec@archiver.kernel.org>; Tue, 29 Dec 2026 04:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V4vlQ7gT;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=B/PiJ2w+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mLAWLtJjr/bE9nlPvhnE4GXwPzCgPgXPbFY1GYv0z5k=; b=V4vlQ7gTiVS6CUxhDd6z45GPw+
	JSWzY/WVrT2YlTUOQPv1g4686YCvUhiVclJUHkwpwlb0DcnnChX2+ODS11SxvhEM4XSe9htXZ/9km
	R8hYAv9u0dNhNDacounOEIUJ34PBrpXSzI2ItbXn7zLGGR928pvRQsFebmnRuhEzOuR5btg6mCyxo
	A2Ui6F7bKSTv1POQK69D2yBNn0qN5L1J9LDKJvRVn3ezWAJyIGiNhObSemh4c8WZTP5vs5ltr/KNX
	o3upE70fE/V4TdQNw8mPMwhUrs6qxDu+JbeRd09dE0kOlPZ1v/CG8DwhaYKU5RtZyOqeF5xlSpQNW
	POT3B/SQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiP6Q-00000003Psf-1WKo;
	Tue, 29 Dec 2026 04:46:26 +0000
Received: from out162-62-57-87.mail.qq.com ([162.62.57.87])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiP6M-00000003Prz-1RKU
	for kexec@lists.infradead.org;
	Tue, 29 Dec 2026 04:46:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798519574; bh=mLAWLtJjr/bE9nlPvhnE4GXwPzCgPgXPbFY1GYv0z5k=;
	h=From:To:Cc:Subject:Date;
	b=B/PiJ2w+ThfT9R+W23Rs977rraCpTPyi1lN3qJJJp3S2oIUuNuLTwePbRwBiUAxUH
	 KwPUbR4CQLOA+LNaKkjXK0m6nFugOFRaTe7jOKEsdpWix/6nB/5Q4flWXP98eXwWL4
	 ApTOw9TEgoeuA9CqTQbTsQeK6xHHQfQRr2J25hPw=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id B8B316E9; Tue, 29 Dec 2026 12:46:11 +0800
X-QQ-mid: xmsmtpt1798519571tu6u7s5li
Message-ID: <tencent_8108C5C1DBA0CDB62C9D62B83BE83657DC0A@qq.com>
X-QQ-XMAILINFO: MOnz+xTS1+9iesNRDlLT36zErnEZV3Ytk9255C4jeQ17VvJjAmxeJj0JqaybTE
	 5g4vDHsbBfW4Pfi47k9O1Znxfn4vqTiuQZoIYXdY50XLPrdLMfVSyd/nofUWh2hjSMfRAk/gL62H
	 j4A8TBswznCtiK+EgW5S+VA22nhDHun7gA0cH2OFT1YrA6vB1sybHXunK1lMROHxmhIpf+q9gWyP
	 HbkcEdfRYjFs2wEu4LQoSR9FYzRcVAxD4vEt/j32oA4oM2PbkKwi5kbQ2eRzSY5BYrzcUFRG0J/S
	 JMLmh29SvNKT4Nw9z1NqrVhCZzD57HwTKXod1+MTXC84F1e0rSG3+pzq+/8QWNRVd/aAGrcGK9KA
	 KaF8gCXC9OEdeurgGpRVk5R0eC5rQO7ENarcYB4Hg3t/e9E0eRLSWC3KOW8KKYeBI1M/zboPuG9T
	 n8eVrUR7XXVTwuNViv3yw5YuJEl5FG6DMfOv4rpkKRG4NqX0R4/tWQuklZwiDHPdjLQI7KfHnC9S
	 E2+uMtQvG4RvDIiECmPPNz/q+iUIcOMq1nKvn4ljYkDdpy/yLJ//7XFWaUiX1kdnp7A08Bxmfxia
	 4x6/mzNE5liRLDxwv+PIIDv2XSbhQPAVRfhqQwQM2GR149Btj0gQQxvEW8QgSJ6EY2Bux8Nf8tFI
	 LNIaQP4RASVELQ+rI6oJPdNIasSuY/EyXZWY8wZK86Z/lPGnh1/y49FOeEZhwv9QbgdeMVvw2qyW
	 72nfDiRDDBy3VE/goveqzUR/2DVz04lZtYiyAELAjri3lRW7968rBCoCa7BW2hAIY9/BSnwufrnn
	 rOIKRff0CsGzgeTfe3pzb6xiTHQuHDFXzo0fO0blHnkF6f/h6LwGaS/mqh6dk20YT/LAQj7HLXgh
	 kSbMyKE8UlDGeZ46hA41zOgLK+sWUX4ZY46anA/1vPIPGH1/vTCZDiQfGWcbRAK7SKDZ30+qLOL2
	 N1BonRGgA7ZRA/Z9io2KiuwPFwx3bY6RaJpEv5qtxEwY+h2j9SN0WBXEdWteQDTF8gvQrZE4rlly
	 nfDR2bobPdlhb+JRt6CkTDsBT3upCTJGoSI25say9T9qAqMok/ZCss5MPEPM3fD4R1Tkwga+DNM0
	 l4Nwiv
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Jingyi Sun <1045704958@qq.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>
Cc: Baoquan He <bhe@redhat.com>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	kexec@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: [PATCH] initramfs: use exclusive end address for crashk_res in kexec_free_initrd()
Date: Tue, 29 Dec 2026 12:46:03 +0800
X-OQ-MSGID: <20261229044603.23947-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_204622_942575_1C13116C 
X-CRM114-Status: GOOD (  11.36  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

struct resource uses an inclusive end address (crashk_res.end =
crash_base + crash_size - 1), whereas initrd_start/initrd_end and
free_initrd_mem(start, end) use half-open [start, end) intervals.

kexec_free_initrd() sets:

	unsigned long crashk_end = (unsigned long)__va(crashk_res.end);

without adding 1, leaving crashk_end 1 byte inside the crashkernel
reservation and unaligned (typically ending in 0xfff). When initrd
overlaps crashk_res and initrd_end > crashk_end, calling
free_initrd_mem(crashk_end, initrd_end) causes:
- On x86, free_init_pages() hits WARN_ON(begin_aligned != begin ||
  end_aligned != end) because free_initrd_mem() only page-aligns end.
- On 32-bit ARM, free_initrd_mem() does not round start when
  start != initrd_start and calls poison_init_mem() starting at
  __va(crashk_res.end), poisoning the last byte of the crashkernel area.
- When initrd is completely contained within crashk_res and ends at
  crashk_res.end + 1, initrd_end > crashk_end spuriously evaluates true
  and invokes free_initrd_mem() on a 1-byte unaligned range.

Return false early when !crashk_res.end (avoiding __va(0) when no
crashkernel is reserved) and compute crashk_end as
(unsigned long)__va(crashk_res.end) + 1 so the virtual address addition
yields the page-aligned exclusive end without passing an out-of-range
physical address to __va().

Discovered by a cross-layer static precondition analysis of
free_initrd_mem(), validated by code inspection across architectures,
and compile-tested on x86_64, arm64, and 32-bit ARM. Not dynamically
tested with an overlapping crashkernel/initrd boot layout.

Fixes: 9c15e852a524 ("[PATCH] kexec: fix in free initrd when overlapped with crashkernel region")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 init/initramfs.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/init/initramfs.c b/init/initramfs.c
index 11030cc..67aef92 100644
--- a/init/initramfs.c
+++ b/init/initramfs.c
@@ -670,8 +670,13 @@ void __weak __init free_initrd_mem(unsigned long start, unsigned long end)
 #ifdef CONFIG_CRASH_RESERVE
 static bool __init kexec_free_initrd(void)
 {
-	unsigned long crashk_start = (unsigned long)__va(crashk_res.start);
-	unsigned long crashk_end   = (unsigned long)__va(crashk_res.end);
+	unsigned long crashk_start, crashk_end;
+
+	if (!crashk_res.end)
+		return false;
+
+	crashk_start = (unsigned long)__va(crashk_res.start);
+	crashk_end   = (unsigned long)__va(crashk_res.end) + 1;
 
 	/*
 	 * If the initrd region is overlapped with crashkernel reserved region,
-- 
2.43.0



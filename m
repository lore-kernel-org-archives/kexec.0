Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BCA606A31A
	for <kexec@archiver.kernel.org>; Sun, 20 Dec 2026 12:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZURd+9fZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=srIhHQV+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yYScgUJOidqmHPUvGiRy+njnBaQSCit7kOdo/iBgRPA=; b=ZURd+9fZkOFgduqWoyP2lAkdbM
	BSbyDQHokfkajdc3eyYifX4AShGIdhjF2dSEPKWeaLAsDtpEA//qY3v1Z7w72GHgPvlgYQ1TeeIHT
	dYu/M4ozBlGWvIAK4MiUPnEYCe7ZWNSr2SwKrwE+/L1/cbBm1VM9WEcnDC/OoG4bLyVz1HAwWPl0K
	vp2XSf5wq0Qkc/cfA4WI/u1PrZt/Rrs7z+OrQYdMTvA0fe7YV+ak03uzOVOkn46//8oW1KrIq+myz
	bNjKRuPMneqybgtMSUeHNpxKSbYmLVIZnMBGETh4Ox6dV31Mh+mqsyz6CqKXfkpCX3MPRRdfObOR6
	De2WNNDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfG9w-00000006Bhp-1yN9;
	Sun, 20 Dec 2026 12:37:04 +0000
Received: from mail-ua1-x92c.google.com ([2607:f8b0:4864:20::92c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfG9t-00000006BhV-2tBq
	for kexec@lists.infradead.org;
	Sun, 20 Dec 2026 12:37:03 +0000
Received: by mail-ua1-x92c.google.com with SMTP id a1e0cc1a2514c-9a35b8802d8so678795241.1
        for <kexec@lists.infradead.org>; Sun, 20 Dec 2026 04:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797770220; x=1798375020; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yYScgUJOidqmHPUvGiRy+njnBaQSCit7kOdo/iBgRPA=;
        b=srIhHQV+XsgckoyMhV8VVwYBbjI0UtIAFGVehNB9hkmBLurtjB8ifVh83M2wg8zoAI
         HRSLFzhS9O/j4N9tMuEMZ7FHN7uPACwPvUFisXlbaUvcqVSn4d+1z0rpIbAs0SQw3OU2
         NLxN8bVxY8HihL/i0tKRIO7dfdfebbiSmO0DHzcR6AjVmBSt2WOKFaNFYksfeStomHFD
         gCRhgyGyiInD9fYOZlNg2hkqlt4xacnlpwHBkmZ2a3qUSA7OMfGTtj0KaYUDqgA25fpy
         bCs0KJ1gFk8jQMFoH82HrO24xHDd7tVThmRn/CbJ/8VLnEydBt9XbnoEB0hnvv9aFPUX
         cnEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797770220; x=1798375020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yYScgUJOidqmHPUvGiRy+njnBaQSCit7kOdo/iBgRPA=;
        b=aiiB/VIHBzaFdf1tgFXDqjeh2mW1hJYx1BO1TSjKkhlRLIQOMMghITaJ8xunZjw3iT
         nXMHwBWrQY0WIMrAytpn/IlVOxE7Sb0VPA14xbBakm6+rOnvOuvJquPtcd4SZisj45y6
         TUB3lcGbJRTtS2zja/IZUjmmVWF4HSRWaoAB5KmdlyCe9d2ba13ZdJ2UUdQHOKl7s8Ot
         izaea1iTpBmkS09rUXE42rrKzbE9ENZqcHOrY/D/iKAi+KxEPHt29QSVONqJILvQm2fU
         xyusZpjifs6myHKx7QWd86HyIg0GHt2/wdfrd/PkdGff/o0IGv0m0oCZNQxtx9p29zrH
         xlsw==
X-Forwarded-Encrypted: i=1; AL+hErELbCrubUUjvKPQcdnuVDANK7iZz2I/zvJ0jzsrL+nRXLQR4Pt9ZJ4M1EQykkabeTRN4g/EzA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHJJ4DVLGqMdF1mQfUmyGf9r21edj3l9TjuLLe3I3qcAbg60mNX
	pFAgPRoD5XWthA01MhaPtmf3yCa1a95Jqg0KGjgOKUdzFSb52QHrlrom
X-Gm-Gg: AZFdTZcYRvbBOx0dsWM/TZ2e+K4Tb4+tDcA1CgUmG2RQn86Qsv6PV/JtivOPDaIldgb
	/cIFEF65T3PljDcbZwoqDNUCx8ZbMgQJ7G0tGZRmf7LC6p/C/MEjM7I5rovi1+L8i9ptOzGEycK
	aAqZ0jfQzaDWoIzMfronJaPIVw2FKFWCzewdU2jCNInE2OAK5KNIf/03CfqQMSjOoSN9bIJyC9M
	wG/WBfP/gazYkXuY6I0Qv3UDC7j463LQLxqjDYbgU+baDXiV22IaqAvrMGjNrq7OqSleooGYzMU
	VcSNrhuskjrMGEzTXOSvj8YzCg4tychIAQCJI0l3JNtVagUrxvxD1RPLR8fG87FSy8IT/eIRM6H
	EVjUde6CzZYDq8avrnRydc01h05bvITP92qzr3yBocZZhfMljUchOVVlCHcxdiZuUFHXGt8FEyx
	eIrB6iQ6YvBGMHCY5us19hvOehqkbKZSECwh2eQUin7pSMEcRY9SIILzgzh4eOwWpfa8rsULVpl
	G6FckseVkvpKEwoyBral9oN55zBCnpHeIbtI1OV5d72sTH323PeshRuyKvqZHnzFwg8itHvJ7+5
	hRDeTqrfK8+Ypk7CWn3jwjYb3Np/T5ktrLJWyaEDwZGMul/lMM+3cNPllhe3cAmnC3R1eZaxbjv
	ZWkdEym4W4WV5Q9w0O40fjIurFKLvSQUMAyOJ06QhjoAImhRjwFMEjE0X6XvHqwyvXqqly6+snh
	Cln8KPQkP7q2yBdWkkGUukKg==
X-Received: by 2002:a05:6102:580d:b0:7db:56a:eb07 with SMTP id ada2fe7eead31-7dd9094e56fmr1131899137.36.1797770219934;
        Sun, 20 Dec 2026 04:36:59 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a9e2sm1391167137.1.2026.12.20.04.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:36:59 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: bhe@redhat.com,
	rppt@kernel.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org
Cc: ruirui.yang@linux.dev,
	coxu@redhat.com,
	akpm@linux-foundation.org,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 1/2] crash_dump: clear keys_header on error to prevent UAF and leak
Date: Sun, 20 Dec 2026 12:36:42 +0000
Message-ID: <20261220123643.5039-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_043701_758436_11ECA0F2 
X-CRM114-Status: GOOD (  11.13  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In crash_load_dm_crypt_keys(), if kexec_add_buffer() fails, kbuf.buffer
(which points to the global keys_header) is freed via kvfree(), but
keys_header is not reset to NULL. This leaves a dangling pointer that
can trigger a double-free on a subsequent build_keys_header() call or a
use-after-free if reuse is enabled and get_keys_from_kdump_reserved_memory()
copies into keys_header.

Additionally, in build_keys_header(), returning early when a key lacks a
description or when read_key_from_user_keyring() fails leaves the newly
allocated, partially populated keys_header unfreed.

Reset keys_header to NULL after freeing it in crash_load_dm_crypt_keys(),
and free and clear keys_header on the error paths in build_keys_header().

Fixes: 479e58549b0f ("crash_dump: store dm crypt keys in kdump reserved memory")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 kernel/crash_dump_dm_crypt.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/kernel/crash_dump_dm_crypt.c b/kernel/crash_dump_dm_crypt.c
index c685497..f8d3b50 100644
--- a/kernel/crash_dump_dm_crypt.c
+++ b/kernel/crash_dump_dm_crypt.c
@@ -388,7 +388,8 @@ static int build_keys_header(void)
 
 		if (!key->description) {
 			pr_warn("No key description for key %s\n", item->ci_name);
-			return -EINVAL;
+			r = -EINVAL;
+			goto err_free;
 		}
 
 		strscpy(keys_header->keys[i].key_desc, key->description,
@@ -397,13 +398,18 @@ static int build_keys_header(void)
 		if (r != 0) {
 			kexec_dprintk("Failed to read key %s\n",
 				      keys_header->keys[i].key_desc);
-			return r;
+			goto err_free;
 		}
 		i++;
 		kexec_dprintk("Found key: %s\n", item->ci_name);
 	}
 
 	return 0;
+
+err_free:
+	kvfree(keys_header);
+	keys_header = NULL;
+	return r;
 }
 
 int crash_load_dm_crypt_keys(struct kimage *image)
@@ -442,6 +448,7 @@ int crash_load_dm_crypt_keys(struct kimage *image)
 	if (r) {
 		pr_err("Failed to call kexec_add_buffer, ret=%d\n", r);
 		kvfree((void *)kbuf.buffer);
+		keys_header = NULL;
 		return r;
 	}
 	image->dm_crypt_keys_addr = kbuf.mem;
-- 
2.39.5



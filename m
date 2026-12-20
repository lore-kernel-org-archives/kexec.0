Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8DA606A31A
	for <kexec@archiver.kernel.org>; Sun, 20 Dec 2026 12:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oIA+jYU/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m3ioLj9y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UxlRLAkJOw8OhOWn01vME+mgPtqZ8tqSs5sGK9tljhQ=; b=oIA+jYU/PAUI+oZNVaJb3/+nn6
	QRi/Alz/7pCYrOupwvByVcWogbO4vtEdZUC7+ezOdpqdoT6DkcDujacVBx865Y1BOPOywYZ+LAUAl
	WEajIy9OSRILU6Iohc0W9wetaE3y6F+kA0kMV571uc8Bi18K0zBvCj6xi7GN6dui5mC3sp7rYrWr2
	vHzsse3GepPkZfLMnriAOR+tF5T3zWPEtwvjEAdiLHirws94koa4zLwZvBKAApvpw0NBNXveqG/R0
	NdB/jQAVOeXmTIO8Gt6YcftENQwOerS7yBQY5eCbWZEema50mLPQYKT3QCypPmMWSgxcRp26kxxr3
	DMACjh6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGTI-00000006CYU-1dYv;
	Sun, 20 Dec 2026 12:57:04 +0000
Received: from mail-vk1-xa33.google.com ([2607:f8b0:4864:20::a33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGTG-00000006CXR-2nYr
	for kexec@lists.infradead.org;
	Sun, 20 Dec 2026 12:57:03 +0000
Received: by mail-vk1-xa33.google.com with SMTP id 71dfb90a1353d-5f039516555so1142143e0c.2
        for <kexec@lists.infradead.org>; Sun, 20 Dec 2026 04:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797771421; x=1798376221; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UxlRLAkJOw8OhOWn01vME+mgPtqZ8tqSs5sGK9tljhQ=;
        b=m3ioLj9yumOApxdwdas3HysdoM57Ky3xmdwaklDhH0sd2TQANVxEH+8StEVNDvUie1
         gkmg/+7QYi9vVHvuF8uNOev/qR0pJY5firqrN9hwHwvafRsd+pFV8f3IrAUZVnHIL1WK
         11z7y4sGGTLFpU3TY5cGp0P/lTwYIyplYahWPYbQyp3lZZdF4jJq08TPEbZQykRY9PEU
         SLE4eKcWsBcFZHaL0DNEamu1gQkjp4Cg1tN9GUVXNCVw7SybgCKXiHNVFpYlJ0Gse0RA
         OEuEicFckN2vOkAkagIm/1/yDMjMNMY5u3tF+qP1x9uWbOIxLspF4+WoETQnYs4N9paS
         tPlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797771421; x=1798376221;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UxlRLAkJOw8OhOWn01vME+mgPtqZ8tqSs5sGK9tljhQ=;
        b=uu7G9lt2PI0Uiqrqf3/6+Y2h2ah87ORs72Kxk8P5R0NaFX6XN5+uK7xZ9GyHf9JFkc
         XeZtEaQvSTbEc2hoxkie6MlvwrR8LSSPj+gv8HDlDgDH46JC2+7NF9IqisLl702HR1Gz
         V3KkWeIEHKrcjFinMQ/sfqbSycyMev4qCz5V780GZvKlcygUau3B/BJXwsts44tUd2HN
         /eUGuwrUkAEIh5q4GT4ooxKoXt/7Y+oc2bMDR4HZ2DhKrCE9E1nsu+lwO77+gKRQEc7H
         siLgTphMo+M1WOQSNVZ6h0earFBJ+gFMbfjOr8qNFkcoLBb5suhq75OrGOI0saIvSdIL
         oB/A==
X-Forwarded-Encrypted: i=1; AL+hErHBXBPn8XcajRMBC02UScnYay48s2dXDOPhRmZaLht/ojKNuqyyq65MBil54pCl19Y5uCp57A==@lists.infradead.org
X-Gm-Message-State: AB4q+uE4S+aBp+mBAIIhtWBt6oGQevQf0STTI6Czgj7pr4iYmszw++D0
	8+0ImWiXx0AIrGsQh/mrDwM4GYwRCQ500Oui59srTTb1QCp5efS+8L1Q
X-Gm-Gg: AZFdTZcwiI3naWIwHancRxzBU5iIfr1LeXUykZAAgM+x0OqqHRwdJ3fFnsTu4BiqUz7
	iXKxj52SFNGKzi+5xOJbo/ZDE1skNjvqXtUqg/iJdzdSHCtWhqtEJ35IiZVYfKUiul07LOn57vE
	9cs6D6ITuzLYHxBlZwWKKQKuQDNexDVw5B4uzhNMPt9IGp8rF2OvgN9ZvY0oirM6U0cDgPaMrJh
	QQYFc26kO3SVYWaanLZZ6a7C5UkRXmelsuIvcUUZwqTIv1NhZrYmRv4PbHuH+fBTl4hjAClMgFi
	M6PzFkEUZixocU6jgbd16roZJqq/x5k3PACagG4XKsDxfaFY7AjnU/57Fv4aIi7DyRomwgf+I/V
	I03n8SXYsZjScoArPyv0356WNC79db4hgv5IW3E/MEn9Qly4yH0X+JeTERWRqw7x6PuDpoNUHGx
	A+385ZN84WrWZuz6r+TjrDd+SV1lLiFvJ001QMNhjSr+9EQsOltDqgeR47PRVZwbuXSA/Syr65h
	fxgiI5d920PX+WhTCNNf+IsCqsoVLBfwJb3gwAA6esSIWy4vCdawWygoOyq9jyQIMPI2Nq7PUl5
	NMXaHxjvVJAnDNf8SUJRjXe0NxL+GtQLOPH7RolbpAtMJ0iZcxoW85TdBFPfFK0F0uPsMDRYoxu
	yYU+dhWzSol2Ggw3zu/4SXqq1ZY/rDcffn6VWLgLrpvCsBQTUevd7zLcgEfQ7LdR9INfhrvveDZ
	pM5FU1rl2XBextyTF1ZTnJ0Q==
X-Received: by 2002:a05:6122:4d1c:b0:5eb:2a6e:d3a7 with SMTP id 71dfb90a1353d-5f1d9ee6605mr922981e0c.12.1797771421071;
        Sun, 20 Dec 2026 04:57:01 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d903cea6sm1085512e0c.14.2026.12.20.04.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:57:00 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: rppt@kernel.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org
Cc: ruirui.yang@linux.dev,
	coiby.xu@gmail.com,
	akpm@linux-foundation.org,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 1/2] crash_dump: clear keys_header and reuse flag on error
Date: Sun, 20 Dec 2026 12:56:32 +0000
Message-ID: <20261220125633.6117-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_045702_745186_D1C8671E 
X-CRM114-Status: GOOD (  12.00  )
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
(which points to the global keys_header) is freed, but keys_header is
not reset to NULL. This leaves a dangling pointer that can trigger a
double-free on a subsequent build_keys_header() call.

If is_dm_key_reused was enabled when kexec_add_buffer() fails, resetting
keys_header to NULL without also clearing is_dm_key_reused would cause
the next kexec_file_load() to skip build_keys_header() and pass a NULL
kbuf.buffer to kexec_add_buffer().

Additionally, in build_keys_header(), returning early when a key lacks a
description or when read_key_from_user_keyring() fails leaks the newly
allocated, partially populated keys_header.

Use kfree_sensitive() to wipe plaintext dm-crypt key material before
freeing keys_header, clear keys_header to NULL on both error paths, and
reset is_dm_key_reused to false when kexec_add_buffer() fails.

Fixes: 479e58549b0f ("crash_dump: store dm crypt keys in kdump reserved memory")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v2:
- Reset is_dm_key_reused to false when clearing keys_header on
  kexec_add_buffer() failure to avoid passing a NULL buffer on the next
  kexec_file_load() (Sashiko AI review).
- Use kfree_sensitive() instead of kvfree() to clear plaintext dm-crypt
  key material on the error paths (Sashiko AI review).
- Clarify commit message regarding kexec_crash_image and the reuse path
  (Sashiko AI review).

Found by static analysis; compile-tested only.

 kernel/crash_dump_dm_crypt.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/kernel/crash_dump_dm_crypt.c b/kernel/crash_dump_dm_crypt.c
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
+	kfree_sensitive(keys_header);
+	keys_header = NULL;
+	return r;
 }
 
 int crash_load_dm_crypt_keys(struct kimage *image)
@@ -442,6 +448,8 @@ int crash_load_dm_crypt_keys(struct kimage *image)
 	if (r) {
 		pr_err("Failed to call kexec_add_buffer, ret=%d\n", r);
-		kvfree((void *)kbuf.buffer);
+		kfree_sensitive(keys_header);
+		keys_header = NULL;
+		is_dm_key_reused = false;
 		return r;
 	}
 	image->dm_crypt_keys_addr = kbuf.mem;
-- 
2.43.0


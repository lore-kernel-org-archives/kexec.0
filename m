Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAC1606A31D
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 17:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A3KumuNF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v1k7D9A3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ut+WkfBeuTORIDp8yp7wZ+Aw4MXDYUKrao73zFYi91Q=; b=A3KumuNFpEevl2
	mIJvX4V0mInj+HFUApiT9/lQ9ZeTDgP6QIF0qQhdgyOJ/2YQQH2cMGX2kzdbioRUiYVXJFK3flbv0
	ZpPVM70HPx+rCeLWXEDoZYhdFbt4gHZuS5lLVsdRSJZPmy8L6SeCF9/OLpoMPSw2XTODTIQkntDl6
	pKAY3sV8g3yCCPDhoZ+askBNxkxT3oaBpvCyskeoqZapwsXVi37cQyyNdKIZCk5j9i9oRP/f06sKE
	hIhXj78KtNeeWsThsksPZGOmY0nUTacl7/5z3ew6X4lNL89ckCt/hkSOGFhttrJCHCG759xwzC8jw
	bQNd2rbrePx4PHpuSpfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdA2F-00000008PRm-1VxC;
	Mon, 14 Dec 2026 17:40:27 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdA2C-00000008POs-2DPL
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 17:40:25 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-3282db206d3so8242818eec.0
        for <kexec@lists.infradead.org>; Mon, 14 Dec 2026 09:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270023; x=1797874823; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ut+WkfBeuTORIDp8yp7wZ+Aw4MXDYUKrao73zFYi91Q=;
        b=v1k7D9A35av6DdRuVp0WVN36ltZTPAL1d4fsfIcr+BsPj802UZcPoXINK2xuoJroPz
         sr0vV82duPeUbrhiSPoXUaNI4FEI3zr7RufCGMPky/gRugaJGV71CTN3N/R6XqXGl9g9
         XOReoi03Ep3ak4/ChbQ0Te/X21kLIV/IIfcdEezaMoxWApwFT89WCRUJEz6WLayFji0p
         zcCe9zk/dwuidmE7SSddp4D54iP2NS6K+uwOL/6REf322FxuDTnwYoR4TEOxnPwoz1Y0
         7iv6AUwPrG6d/nhC/IT1qPn9gh4pcXVpI8J0vFS3MYWYvdwXZFNHN5iLBwIoOr3Zfyrg
         e/7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270023; x=1797874823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ut+WkfBeuTORIDp8yp7wZ+Aw4MXDYUKrao73zFYi91Q=;
        b=Yr2Er1tZ5gyEprbR4P1OGqBysY4LViA79bymFMzvqeomN9jEFrh5zZJmIgnDeTAbwi
         6jZYTeySNNZeLrZLD2bJBaM8fZOrBEhe2g2iiaLzzt0rTVvCRt3kF1sKmC5+FkBbV9S5
         W5HqwiT3sUKbwVYN8DsMGuP+PH9hpLC9tbJnYSpPX/bcRo81vTxl/Bp/k718GoxROCSv
         kYJpy0lnav8taYvVBixnLxIKTaCVY0nFpNVdPQL5o+0FO/4hsCeGUOfmRDquoVd70lPE
         1mFRZUQ7QOaWAR4YL8cpiR8JWOGaLmOdrae60nhneqwh30VLa1OrYRzfRR96uiGyJ8RE
         kBIg==
X-Forwarded-Encrypted: i=1; AL+hErHOvD2AHGQiLXwLs8IHRou0NVTUw6YMa18EBTnlWf8h2aP97lnlxNED1n+tekiJFCDu/hwnOg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFq44K/fb5F26H2CH3CB/qwlavprU4UgMvd4eav/JcQTmbsYbGQ
	5mJ00RPZOYfKL2tNk163r9AXjYrLF8WUBdOrPg2C+gheADBFkOuifXNzd8qbxnFj
X-Gm-Gg: AZFdTZe2uY756vJ8BxU96TCFqxRVJp6Y9TCfMMrT9sYIdg4ISuObuBixZ3EbGa4kJqd
	Lgb7Sktqnzyp3L8orZdijcV22coZvqPms5OtwXbXk+M8VQvs3fB4SlcYt6PHNdLETCUeevAFcv4
	W1ewUfQuj1LQg4+6f2d8zmdc+CZR7twppqBU8YGJBYWL0GrUR0Qr+Ej6smKT69h+wUAVjQYv31I
	BNvGXJhFz22LewDw00K1esFfaWXn8vQ8Za2iFOKr5h+AbmsY56Z3vglIbSDxO7xF2fQfYp1C3mS
	BrKFrP+YnaA2/ZkQBxZ1nwFM4t6bUqEPw8PgSw/XBbllqjI6dM2M6k5jidTfR0qYdef5Gh1oxZh
	X99G1gYMkw2TlaMiD60ji2PUIMZrNlXi031d5e1be+43sSiflHXtYJ1aoVoxnK+EVbDJDTvo8ZH
	2b1cH7fVYUMA8WkEAsAlFfgRLAS/CoIEw34FvdOVLaAN7xXAdybAi4fMhR21PwAdeJzrz2KjAys
	5it4mzVGA1YocHdj3hu/G4KPfTxUZ/O5x7+kQWlxaC6hEtnIXULrECWHm38DOCkvaLuiujoWchn
	GCdEualYwF0+GDio091F4rk8bKKgsQqXsHBElCVwke4haBu4zofZ1Ce3b1XA83ylEc1W8Zb+hoI
	zut0NXyoxJTTb+TYUEJGbwC2ltJe2iDfvcA==
X-Received: by 2002:a05:7300:4305:b0:389:fbcc:cde1 with SMTP id 5a478bee46e88-389fc99ada9mr7846197eec.39.1797270023363;
        Mon, 14 Dec 2026 09:40:23 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm26716819eec.20.2026.12.14.09.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:40:22 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Frank van der Linden <fvdl@google.com>,
	Jiri Bohac <jbohac@suse.cz>,
	kexec@lists.infradead.org,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [PATCH 2/2] crash: fix wrong reserved CMA size in log message
Date: Tue, 15 Dec 2026 02:39:02 +0900
Message-ID: <20261214174009.95841-3-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214174009.95841-1-ekffu200098@gmail.com>
References: <20261214174009.95841-1-ekffu200098@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_094024_583072_E43BF2CE 
X-CRM114-Status: GOOD (  12.04  )
X-Spam-Score: -1.9 (-)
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

reserve_crashkernel_cma() prints the requested size, but the reserved
area is rounded up to CMA_MIN_ALIGNMENT_BYTES.

For example, crashkernel=128M,cma on arm64 with 64K pages prints
"crashkernel CMA reserved: 128 MB in 1 ranges" but reserves 512 MB.

So print the size of the reserved area instead of the requested size.

Fixes: ab475510e042 ("kdump: implement reserve_crashkernel_cma")
Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
 kernel/crash_reserve.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
index eee37a11380c..84b8d31cfc55 100644
--- a/kernel/crash_reserve.c
+++ b/kernel/crash_reserve.c
@@ -500,7 +500,7 @@ void __init reserve_crashkernel_cma(unsigned long long cma_size)
 			crashk_cma_ranges[crashk_cma_cnt].start +
 			cma_get_size(res) - 1;
 		++crashk_cma_cnt;
-		reserved_size += request_size;
+		reserved_size += cma_get_size(res);
 	}
 
 	if (cma_size > reserved_size)
-- 
2.53.0



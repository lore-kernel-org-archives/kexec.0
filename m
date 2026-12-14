Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925AF606A329
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 17:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=keWQsWEZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wH6tr8E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d3nHZ+8kNqaVWa8jVmtZa+Fb/mvEPfu4b5YX9qKW8Ec=; b=keWQsWEZ8urzub
	3j9b3zixohkrtKN8TMuqdlyGTOT+xmtA+FyFvnevKlE6sx2fB3h4F9PJiBWPm3ThEFeN7xzRSnL5x
	P/0evDkzCYofA9sx4EM5w1zDHE+plFbacxR/gkX7lh5QlqJSrnVLMtqr/wleKa/xUn14v2EvVFPk9
	7PIju+Ha1OYJPm+rO5SdurQDA6xCkUb65dtE2WbieyY7Wf3QkthTOviZH6Bh0BdyZ2VRA6dPakEs7
	AJtILYjuSHfIJuzuHuAxjLgU/mFj7u2DYXoJewah8Xx/a0rr87b/9eWAQ73D9hRa13ZZSuW50ukXe
	dSryiMdl3i/pM5+b3jig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdA2C-00000008PPA-1BMT;
	Mon, 14 Dec 2026 17:40:24 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdA29-00000008PNb-21b7
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 17:40:22 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so3056663c88.0
        for <kexec@lists.infradead.org>; Mon, 14 Dec 2026 09:40:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270020; x=1797874820; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d3nHZ+8kNqaVWa8jVmtZa+Fb/mvEPfu4b5YX9qKW8Ec=;
        b=0wH6tr8EC3uwP4VyxQlSXTGTX1tmzzWgszAIDaxfbvPEbCu9o02grlRPR++jsezAgk
         pMk9IjtPCzqEl2/edyeyAdgQr2VNGkl7pj2O5zV1vEMFjEjtd+Dm3MC8k7binbvL1NTR
         QHZX6G3JuDdlm0PCj0ivPlKeT07afCpzac7h6TPqf8jf6j90r87h2SCRfZ7W3DPDNQ0r
         GkOKEcSQbaf/dxd2B9mSPzZEp/BsNps1RldxHzpSozunHtoVSGB/wRaPDgQfODI1ziVj
         mmzDSbtkWTLI3tPEc2y0mtsVvwLjQY3xs3K34R2dHGfY3OJ/c4bdUVjRzkPwk9vDIU8Q
         w72g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270020; x=1797874820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d3nHZ+8kNqaVWa8jVmtZa+Fb/mvEPfu4b5YX9qKW8Ec=;
        b=u/xRvg1FcQm74S3yMjjDcIWQkx9sRqDa+bUcIlLh/F7f6vyIjm3ikFvMNVCAI2cf2T
         FodUY0zFsijvKtJ5EER6EzUkgxLoIpUSET4Sqvs1iSwLWo4gUaPHRd4XXmVwag77T1qW
         2eGsH3ziXFwKvf/C89oeqIEVSVQGlY89Pf/CLA/MXRLg4fuR3La8HNg6lLA4Nhd5aCbu
         g3/hWhJLnmHiFuqDomKfC3ZrV3vmUpfElWAEHa0LctK0323LzOSyN0mWLnKIb+NntuFV
         4o4n9SDZVTR5tglXhCPBvM5Am9rOVWojv3SS8Wpu73XHMKXveBuheSIEXxYqSyF0Y5n5
         SHGA==
X-Forwarded-Encrypted: i=1; AL+hErHC5dyyH+5oACqd5vDDg1zBoyKvwTLsbyAsLTai+hM3a6DABW7UZXmV19xpxkY6RNU/UFDXHA==@lists.infradead.org
X-Gm-Message-State: AB4q+uH7YXwsaXxA9frEVaKYC/aeVuvErlaVI7/NP9CA+0Q1W7yix5uj
	U1DmQedMPGx1nmMtG0dyJy48cKoOGZ1xMGNX9KcCqvYWU41vtjIigweq
X-Gm-Gg: AZFdTZdPtqrHNGqWmtFj0QKIMqoDdyOvBoqfH4wfGRcm9Ob7JYYNeJb7qAkfQ4ARZFQ
	ntIPn9RrE/ShqhghPz9/eUQAvGEUsi6sXAq2ez/XBrYx0hI45cX2fL7W7gLYm32UADs7ya9d3pq
	+1UR6FKT3uZ8ZAu3FOBKPROB9hv1TuKkIfazj7LgC4eVQytBld6lixVXx1usua3O2O+tcCU/ivj
	T1xQLpbMYM1EfaqeGHrswQJcAnmIrPPoLlLDyqEaEwUbNVgvoEFqBEu2PGDbwwCtuAEdEbr5Xvw
	n+g5uRU1FO4ML27y0Gr+3flhg1lHy3KbNlMEtDJ//7PgPHBS5SarOTCgLOoz5gb3AJOUmr4Pu7n
	XJ/oo5Ow1Z3tdCf9hI7w/Jj2AVntLvYKHbmaCjbWr+TXFPN42vPFcf2fgwJxP2DZ5ojbCWUVBlb
	TcvDdUsltaoJjorbqUHxgI+Y1TIraTbki+8q5GA+VKk0J4EmviR4CKIEECP5k8Nadi7t4XZGBD7
	Eef1G0akB7NHMpvk0l37h4mIDT80gxaBMaBcV2X9vp+v+frH2jrunoWPGIj/z2+pUgJ0KB+pWbk
	J7qpWBlQFaLS2xifddf+WVnyKBevLq/q4wAR/KQzn3ycYWneLSXw+lOrngNA+14VQsNhkX3VqD5
	zFPvd0djBbIgyrN4J/vpEnKYDzEAThTTT7A==
X-Received: by 2002:a05:7300:b584:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389f6341b3bmr9445494eec.16.1797270020358;
        Mon, 14 Dec 2026 09:40:20 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm26716819eec.20.2026.12.14.09.40.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:40:19 -0800 (PST)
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
Subject: [PATCH 1/2] mm/cma: fix wrong reserved CMA size in log message
Date: Tue, 15 Dec 2026 02:39:01 +0900
Message-ID: <20261214174009.95841-2-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214174009.95841-1-ekffu200098@gmail.com>
References: <20261214174009.95841-1-ekffu200098@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_094021_532141_77ADCC4C 
X-CRM114-Status: GOOD (  11.03  )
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

cma_declare_contiguous_nid() prints the requested size, but the
reserved area is rounded up to CMA_MIN_ALIGNMENT_BYTES.

For example, cma=128M on arm64 with 64K pages prints "Reserved 128 MiB"
but reserves 512 MiB.

So print the size of the reserved area instead of the requested size.

Fixes: c009da4258f9 ("mm, cma: support multiple contiguous ranges, if requested")
Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
 mm/cma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/cma.c b/mm/cma.c
index de35cfc02340..a380df91417b 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -678,8 +678,8 @@ int __init cma_declare_contiguous_nid(phys_addr_t base,
 		pr_err("Failed to reserve %ld MiB\n",
 				(unsigned long)size / SZ_1M);
 	else
-		pr_info("Reserved %ld MiB at %pa\n",
-				(unsigned long)size / SZ_1M, &base);
+		pr_info("Reserved %lu MiB at %pa\n",
+			cma_get_size(*res_cma) / SZ_1M, &base);
 
 	return ret;
 }
-- 
2.53.0



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232FB606A31C
	for <kexec@archiver.kernel.org>; Mon, 30 Nov 2026 04:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dMinVecg;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=mrpnBLv2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oH+n4oNzQCoXCabZPzPTgo2oqxd+7c8xquc017bAMVM=; b=dMinVecgF4S3EWut9JegRyDpuI
	07c97rz6KXn7nCOH6qL9OLuNGmwQJpGq9OPYIVjWE6Dwb2IxZ6GZ+6scfYAKG9yaIm5PVKEXl28P5
	CIdzqevS+6Tg2ZfJBh9R8El7tlqNoQdY77CesM6u2xc3jSbMVeXKXo0js7sqSUwKNsnMo5N3OBQLY
	UdPbjlRKOH1mNInOlwffUaq959PYz/tTONtOi/W+yndj6K2DosCND4MUOCoiHWhvLcnQIkvRp4k2b
	Y6sNb/hFaArA7uMifUEKmvr2WlhfKijFqaVOT98TAXMEHoeAPpDu0MYz2J6HSEKaJdJC+LvvyZuZV
	18frqDog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsrX-00000003BoY-3bu2;
	Mon, 30 Nov 2026 04:19:35 +0000
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsrU-00000003BlK-1Mqm
	for kexec@lists.infradead.org;
	Mon, 30 Nov 2026 04:19:34 +0000
Received: by mail-yx1-xb12c.google.com with SMTP id 956f58d0204a3-67db89857abso10185453d50.0
        for <kexec@lists.infradead.org>; Sun, 29 Nov 2026 20:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796012371; x=1796617171; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oH+n4oNzQCoXCabZPzPTgo2oqxd+7c8xquc017bAMVM=;
        b=mrpnBLv2Ofz3HfR6UA1dY0AEtVcM/HIzItaoUWpEt4pk9PpdO04RwTh8xTcWUDB3Ev
         qG2bHktztTsM9+y2STGNyNpHBw1IJYrye/Pf4AL/Nn7nbFcKu6Da1ghVP+ll6cxcFcyP
         9OQUGpMjSIlkMg18+EVOsfGejG/pb5tFoexUY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012371; x=1796617171;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oH+n4oNzQCoXCabZPzPTgo2oqxd+7c8xquc017bAMVM=;
        b=qRWdYTGd/yfEK8XFcqmiMCO//eXkqt25vCiWKaCRKfN1GSYU0oKl0PHDvUuqG5ftVx
         egnjzMCSPV7X7ohQ7RWlONp1/EIU/VtZp/abFIYzM50f8kt2i30Yizmzaq7JVVJaFGfx
         gvTyoj5+Jr1MLv7H/DxX1SVvk3GehWgTQmhJI59v1Lu6NXlx4ImlGI0E9WLtO3lWIBK3
         QiEd+3giUBsg2cUPyOZGYDOnjRIfUf90D5CjxzAkSX3ZRxCtbR4WHxGW28KxP76K3W6Y
         zilcAt6jL7fsQwrEKqOJt3qmSIrpP2bwAHNiyQlMOgOtUZvufPmAuXj+MAfXyRE/8MXe
         YQBg==
X-Forwarded-Encrypted: i=1; AL+hErHKp64yKNw6DRCMvrF+AwWGw8I1F0x/ObOAbPUhbSkxLbQa9BsStBqwHum6VhfpamvtXmmeOw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8c4LzqdJ1AwRfHWbN45XO4Fw4S14eZgGiQwWU3JJOAsGm3itHn
	CbW84o25O3Cl7Dn2wRUDqr83+fu+brRXQwmJ0HwoLpE+TXCz1BJ8cS+vWQXhVkgYNMU=
X-Gm-Gg: AZFdTZc2TUfcPt3LeZLEFlnE/lNODiz0lG3JD/59ssRK5Mc3n4gnnh5pzW4AqJblEIr
	ROEvcEXmDabjBjMrY6oeBwSN4XGe6WMl+9FBwRBTFPQoVkCiUZT4gpXqqxqujb+RFiQ+/rYddoQ
	JlZsZN3Vit8XIfJtqNGcyxLin5DTuWZdr0Zufdq7nYckW1hRdpaKg7I36AWnPKX1qunTuk5hcLK
	EYXmnMunCMTJs+kEGmU9XguWDGmZlbP4P2ifvNNG7cSwaZjFCKNzzL8p0o/r54CuoVz4kIB5FiO
	LG/v+nJrS4M1bM9HrZeko5R9+G5xFFd+tqpTsTSpyMUsf8dAFjYTZj9RUt53mZdDmXvpKUVVEXp
	+GnenLPlU39HdplV6nkQaiQ99Jqz9Vutffn441lbzdPtqv9UyISFrY8pLE+CyAImQfvIlOtxw7e
	vy/0tuCxWMPM0VPfMnsk9eBERC3ZiqTcLJA8ye9lRsMLGEUXvG67v3kxz1ANulrcZuGECCa0y/t
	XympFqJuVjRf1571aZGZmyfyebCOt5wYx9W7X7BI/mf6eD0BP2qk/Qkp0DWekVymvuoZn6exmHT
	aqeiWE8yvODxij8s5AYnptbicLDD6InNSt/yM5DBWGN2++9jvx3lr/VVnI6jXk52EzfTRYsCKjS
	knqbgpojumpVNrL8OHH5EqxUkQJxWzBlQGBfSljU8dI1QOjs7i1md4JjQaIJuhrIdo/UHW+iVcN
	fjfFcn08H3SUIgGn3Svhkt2uKbI0IUN21/ixWnXfOUcXqUgNmdi7rFICkmeDvUsQSEaYJMu5HMB
	WvuUNLP0hX4pkiycvM1HJY=
X-Received: by 2002:a53:ac90:0:b0:67b:f57b:e83f with SMTP id 956f58d0204a3-67df447f272mr11691302d50.84.1796012370912;
        Sun, 29 Nov 2026 20:19:30 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67e7c416511sm2788116d50.6.2026.11.29.20.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:19:29 -0800 (PST)
Date: Sun, 29 Nov 2026 20:19:27 -0800
Message-ID: <938471ed890adef632dba597bbbfb22f070b85e2.1796006500.git.chris@chrisdown.name>
In-Reply-To: <cover.1796006500.git.chris@chrisdown.name>
References: <cover.1796006500.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] kho: count bootmem in CmaTotal
To: Mike Rapoport <rppt@kernel.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Hildenbrand <david@kernel.org>,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_201932_384902_8F409E01 
X-CRM114-Status: GOOD (  10.54  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

/proc/meminfo shows totalcma_pages as CmaTotal, but cma_new_area(),
cma_drop_area() and cma_activate_area() only update it for their own
areas. As such, bootmem is never in CmaTotal. Bootmem pageblocks are
MIGRATE_CMA though, so their free pages are in CmaFree, and without any
other CMA areas CmaFree ends up larger than CmaTotal. For example, with
4 GiB over two nodes and kho_bootmem=32M,512M,256M, which is 1056 MiB of
bootmem:

                 cold boot   after KHO kexec
    CmaTotal          0 kB              0 kB
    CmaFree     1070844 kB         998984 kB

Let's add bootmem to totalcma_pages wherever kho_init() adds it to
zone->cma_pages, that is, after init_cma_reserved_pageblock() on a cold
boot, and in kho_account_incoming_bootmem() on a KHO boot. This happens
long after mem_init_print_info(), so the "Memory:" boot line doesn't
change.

With this applied, CmaTotal has bootmem accounted correctly after both
boots:

                 cold boot   after KHO kexec
    CmaTotal    1081344 kB        1081344 kB
    CmaFree     1063116 kB         983884 kB

Fixes: 3dc92c311498 ("kexec: add Kexec HandOver (KHO) generation helpers")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index ac9f101b00b8..15fb892a4412 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1890,6 +1890,7 @@ static void __init kho_account_incoming_bootmem(void)
 				continue;
 
 			page_zone(page)->cma_pages += pageblock_nr_pages;
+			totalcma_pages += pageblock_nr_pages;
 		}
 	}
 }
@@ -1949,6 +1950,7 @@ static __init int kho_init(void)
 		for (pfn = base_pfn; pfn < base_pfn + count;
 		     pfn += pageblock_nr_pages)
 			init_cma_reserved_pageblock(pfn_to_page(pfn));
+		totalcma_pages += count;
 	}
 
 	WARN_ON_ONCE(kho_debugfs_blob_add(&kho_out.dbg, "fdt",
-- 
2.56.1



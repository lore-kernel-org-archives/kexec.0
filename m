Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9749F606A32F
	for <kexec@archiver.kernel.org>; Fri,  4 Dec 2026 15:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MdvDvd8V;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ft5yAOM3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=; b=MdvDvd8VsYqaSaJhowPiMRwxSG
	PRc9yo6FuaGOGfcpsgwCZkrjBoqjL1fOQKz6QO/U3vvcaEWrhyE/MDYtGpg4uVtxm8c5dN4OxCWPK
	Z7YudpgBonNpXB2RtO3ukyB0ZovpOEQLH4+CIFB+rus37SB1+lM+LNEsqz7DlxHpfMGK/w+fKSbKg
	XI9I0JF9euIEID5mqwawqXyZfo5yBxr6XcQA4juqowtTx956de5T9pnbLZlQ27TMLbUC02S24AOMt
	zZTwqoImDP7aRTeTjzDZfwALAwNR203nyyevYVw8lnbyN9rAypIEmZtPJ59SC7h4GG+4WGk5cOYSn
	8R8wfVew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVWF-00000000oyW-0p6l;
	Fri, 04 Dec 2026 15:48:19 +0000
Received: from mail-dy1-x1348.google.com ([2607:f8b0:4864:20::1348])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVW9-00000000ovX-2hAD
	for kexec@lists.infradead.org;
	Fri, 04 Dec 2026 15:48:17 +0000
Received: by mail-dy1-x1348.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso1596201eec.1
        for <kexec@lists.infradead.org>; Fri, 04 Dec 2026 07:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796399292; x=1797004092; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=;
        b=ft5yAOM3Lobju9TLFkB6s0R7zXlnNfqNyDnmvX1wcxf98SAj1nw4p2H5f7tO786phl
         nDjodicO+wezTVHti6F7RPt6+fW+jSxQrsU1uFCQem3A0hW7CbHU0ljGxv4u7eijOeVj
         gn0xs+Hlag2MEsRpmzhprRoVOp4JR2SQIHPZtOeSAaMEErmO+Aee2CZwUsObLB6Cfz+O
         Ixf0bkRNbeWIbcn/Y3fo/ALy4qX8JsKsLWRF7oc+6P+8XJhE/EFrOCcrwedgnSa0E5AT
         wlBVEYmhwmIFEKY1SPv+qzpcEIUcPk3xHhQxFAslF/Yr1hmzrN8Mq9l2+s1gmtQQ9k3u
         VIwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399292; x=1797004092;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=;
        b=R21vYTuRl2GwpZ/jCipl0OtAM0fJjQ7VQmc/xrSu8V03ihX0gpXhVUOSwo0xZSv60y
         b+WEiBeUWgRVY34o8s75A44iaw0avGpyEcVkcG4RhotzAj0rFwo3u6EUSBozMgP6asLx
         RjeepegCeT4In65z4THdfIVAjynmnwHbrwGnHWMCb/KDilqg/3nArhEgaT9W2zuO13Bc
         Fy1M+u+EJjzZOJnZYgDXGxFggZP8AmZWQ/hwEhW3MR2ENRCQzfenGRy7Yjy816e/kdR+
         gouBaMjyu0EGpZU101AXEivoasekZRc4c5XVggd2lDSCgOsYh/zerm/C5X36W/S8iiJ+
         2rPA==
X-Forwarded-Encrypted: i=1; AL+hErG/Hg2uV9lQ014UxW0YibEUTDAD409YLWVcekv3CWAU+YKKBhKMOPCJsZlNYJFvAypmY6mzrA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGBF0xiF6Cgg835JBfbqRQFJSdQOok5Tt8DMVp0agaR5wRKPNLZ
	ak7jHWXYwE/RIdmInRnbZ+0UhRhsbSONg+thuDKb2N//RN1tfUkzBlQPhvwiJqxKA1xJdeZvjmF
	9dfnWh08TeJqwaxqmVRsf7rxQ1Q==
X-Received: from dybnq7.prod.google.com ([2002:a05:7300:e507:b0:351:4a2a:1ece])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:430b:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-387521e1bcemr2901220eec.30.1796399291578;
 Fri, 04 Dec 2026 07:48:11 -0800 (PST)
Date: Fri,  4 Dec 2026 15:47:50 +0000
In-Reply-To: <axErzFs_riTWoR9a@monoceros>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-7-suseendranb@google.com> <axErzFs_riTWoR9a@monoceros>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204154752.3621702-1-suseendranb@google.com>
Subject: Re: [RFC PATCH 06/11] dax/hmem: bind extmem platform devices with
 per-region alignment
From: Suseendran Bhaskaran <suseendranb@google.com>
To: "=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?=" <u.kleine-koenig@baylibre.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>, 
	Alison Schofield <alison.schofield@intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Changyuan Lyu <changyuanl@google.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, David Rientjes <rientjes@google.com>, 
	Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>, 
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_074813_812326_38727272 
X-CRM114-Status: GOOD (  16.03  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Uwe,

Thank you for the review. All three points make sense.

On Thu, Dec 03, 2026 at 09:50:56AM +0100, Uwe Kleine-K=C3=B6nig wrote:
>>  #include <linux/platform_device.h>
>> +#include <linux/mod_devicetable.h>
>
> Please don't add that header. I work on removing it and
> <linux/platform_device.h> already gives you struct platform_device_id.

Will drop it in v1.

>> +	struct memregion_info *mri =3D dev->platform_data;
>
> IMHO this should be const, I think that needs another const for
> alloc_dax_region() so that should probably go to a separate patch.

Agreed. I'll make alloc_dax_region()'s range parameter and mri const in
a separate patch in v1.

>> +static const struct platform_device_id dax_hmem_ids[] =3D {
>> +	{ "hmem" },
>> +	{ "extmem" },
>
> Please use named initializers here (i.e. `{ .name =3D "hmem" },`)

Will switch both entries to `{ .name =3D ... }` in v1.

Thanks,
Suseendran

